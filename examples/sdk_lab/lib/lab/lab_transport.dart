import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'lab_payloads.dart';
import 'lab_scenario.dart';

/// One recorded request (mock or wire mode).
class LabRequestRecord {
  LabRequestRecord({
    required this.transport,
    required this.field,
    this.kind,
    this.variables,
    this.query,
    this.sessionKey,
    this.bearerToken,
    this.callOptions,
    this.method,
    this.url,
    this.headers = const <String, String>{},
    this.body,
  });

  factory LabRequestRecord.fromTkwf(
    TkwfRequest request, {
    required String field,
    String? query,
  }) {
    return LabRequestRecord(
      transport: 'mock',
      field: field,
      kind: request.kind,
      variables: request.variables,
      query: query,
      sessionKey: request.sessionKey,
      bearerToken: request.bearerToken,
      callOptions: request.callOptions,
    );
  }

  factory LabRequestRecord.fromHttp(
    http.Request request, {
    required String field,
    String? query,
    Map<String, dynamic>? variables,
  }) {
    return LabRequestRecord(
      transport: 'wire',
      field: field,
      variables: variables,
      query: query,
      method: request.method,
      url: request.url,
      headers: request.headers,
      body: request.body,
    );
  }

  final String transport;
  final String field;
  final TkwfOperationKind? kind;
  final Map<String, dynamic>? variables;
  final String? query;
  final String? sessionKey;
  final String? bearerToken;
  final TkwfCallOptions? callOptions;
  final String? method;
  final Uri? url;
  final Map<String, String> headers;
  final String? body;

  bool get isRaw => query != null;

  String? header(String name) {
    final lower = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == lower) return entry.value;
    }
    return null;
  }
}

/// Shared scenario-driven backend used by both lab transport modes.
///
/// - mock mode: [handleMock] feeds `TkwfMockTransport` (no retry/timeout/header
///   pipeline; normalised errors are injected directly).
/// - wire mode: [handleHttp] feeds a `package:http` `MockClient` so the real
///   `GraphQLTransport` pipeline (tenant headers, retry, timeout/cancel) runs.
class LabBackend {
  LabBackend({
    LabScenario scenario = LabScenario.normal,
    this.latency = Duration.zero,
  }) : current = scenario;

  /// Current scenario, read on every request.
  LabScenario current;
  Duration latency;

  /// Number of upcoming requests answered with HTTP 500 before succeeding.
  int failuresBeforeSuccess = 0;

  /// When > 0, `eventEnvelope` emits this many events (resource tests).
  int burstCount = 0;

  final List<LabRequestRecord> requests = <LabRequestRecord>[];

  int get callCount => requests.length;

  void setScenario(LabScenario value) => current = value;

  void reset() {
    requests.clear();
    failuresBeforeSuccess = 0;
    burstCount = 0;
  }

  Future<Map<String, dynamic>> handleMock(TkwfRequest request) async {
    final query = request.field == 'raw'
        ? (request.variables?['query'] as String?)
        : null;
    final field = query == null ? request.field : _fieldFromQuery(query);
    requests
        .add(LabRequestRecord.fromTkwf(request, field: field, query: query));
    await Future<void>.delayed(latency);
    request.callOptions?.cancelToken?.throwIfCancelled();
    return _respond(
      field: field,
      isRaw: query != null,
      variables: request.variables ?? const <String, dynamic>{},
      mock: true,
    );
  }

  Future<http.Response> handleHttp(http.Request request) async {
    String? query;
    var variables = <String, dynamic>{};
    try {
      final decoded = jsonDecode(request.body);
      if (decoded is Map) {
        final rawQuery = decoded['query'];
        if (rawQuery is String) query = rawQuery;
        final rawVariables = decoded['variables'];
        if (rawVariables is Map) {
          variables = Map<String, dynamic>.from(rawVariables);
        }
      }
    } catch (_) {
      // The transport always posts JSON; a parse failure falls through to a
      // field-less response and is asserted by the caller.
    }
    final field = query == null ? '' : _fieldFromQuery(query);
    requests.add(LabRequestRecord.fromHttp(
      request,
      field: field,
      query: query,
      variables: variables,
    ));
    await Future<void>.delayed(latency);
    final body = _respond(
      field: field,
      isRaw: query != null,
      variables: variables,
      mock: false,
    );
    return _httpResponse(body);
  }

  // ── scenario decisions ──

  Map<String, dynamic> _respond({
    required String field,
    required bool isRaw,
    required Map<String, dynamic> variables,
    required bool mock,
  }) {
    final scenario = current;

    if (scenario == LabScenario.networkError) {
      if (mock) {
        throw DomainClientError('Network error', TkwfErrorCodes.networkError);
      }
      throw http.ClientException('lab network down');
    }

    final status = _statusFor(scenario);
    if (status != 200) {
      if (mock) throw _mockError(scenario);
      return <String, dynamic>{'_labStatus': status};
    }

    if (scenario == LabScenario.authFailedGraphQL) {
      return <String, dynamic>{
        'errors': <Map<String, dynamic>>[
          <String, dynamic>{
            'message': 'Login failed',
            'extensions': <String, dynamic>{'code': 'AUTH_FAILED'},
          },
        ],
      };
    }

    final data = _dataFor(field, isRaw, variables);
    if (scenario == LabScenario.malformedBody) {
      return mock
          ? <String, dynamic>{
              'data': <String, dynamic>{field: 'not-an-object'},
            }
          : <String, dynamic>{'_labRawBody': 'not-json'};
    }
    if (scenario == LabScenario.partialSelect && field == 'paymentLog') {
      return <String, dynamic>{
        'data': <String, dynamic>{
          field: <String, dynamic>{
            'totalCount': 1,
            'nodes': <Map<String, dynamic>>[
              <String, dynamic>{'id': 1},
            ],
            'pageInfo': <String, dynamic>{
              'endCursor': 'MA==',
              'hasNextPage': false,
            },
          },
        },
      };
    }
    if (scenario == LabScenario.eventEnvelope) {
      final events = burstCount > 0
          ? <Map<String, dynamic>>[
              for (var i = 0; i < burstCount; i++)
                <String, dynamic>{
                  'name': 'lab.burst',
                  'type': 'Burst',
                  'data': <String, dynamic>{'i': i},
                  'timestamp': '2026-01-01T00:00:00Z',
                },
            ]
          : <Map<String, dynamic>>[
              <String, dynamic>{
                'name': 'payment.updated',
                'type': 'PaymentLog',
                'data': <String, dynamic>{'id': 1},
                'timestamp': '2026-01-01T00:00:00Z',
              },
              <String, dynamic>{
                'name': 'payment.updated',
                'type': 'PaymentLog',
                'timestamp': '2026-01-01T00:00:01Z',
              },
              <String, dynamic>{
                'name': '',
                'type': 'Noop',
                'timestamp': '2026-01-01T00:00:02Z',
              },
              <String, dynamic>{
                'name': 'malformed',
                'type': 'Broken',
              },
            ];
      return <String, dynamic>{
        'data': data,
        'extensions': <String, dynamic>{
          'tkwf': <String, dynamic>{'events': events},
        },
      };
    }
    return <String, dynamic>{'data': data};
  }

  int _statusFor(LabScenario scenario) {
    switch (scenario) {
      case LabScenario.authRequired401:
      case LabScenario.authExpired401:
      case LabScenario.invalidCredentials401:
        return 401;
      case LabScenario.forbidden403:
        return 403;
      case LabScenario.rateLimited429:
        return 429;
      case LabScenario.badRequest400:
        return 400;
      case LabScenario.serverError500:
        return 500;
      default:
    }
    if (failuresBeforeSuccess > 0) {
      failuresBeforeSuccess--;
      return 500;
    }
    return 200;
  }

  DomainClientError _mockError(LabScenario scenario) {
    switch (scenario) {
      case LabScenario.authRequired401:
        return DomainClientError(
          'Session expired',
          TkwfErrorCodes.authRequired,
          httpStatus: 401,
        );
      case LabScenario.authExpired401:
        return DomainClientError(
          'Session expired',
          TkwfErrorCodes.authExpired,
          httpStatus: 401,
        );
      case LabScenario.invalidCredentials401:
        return DomainClientError(
          'Invalid credentials',
          TkwfErrorCodes.invalidCredentials,
          httpStatus: 401,
        );
      case LabScenario.forbidden403:
        return DomainClientError(
          'Forbidden',
          TkwfErrorCodes.forbidden,
          httpStatus: 403,
        );
      case LabScenario.rateLimited429:
        return DomainClientError(
          'Too many requests',
          TkwfErrorCodes.rateLimited,
          httpStatus: 429,
          retryAfterSeconds: 2,
        );
      case LabScenario.badRequest400:
        return DomainClientError(
          'Validation failed',
          TkwfErrorCodes.invalidArgument,
          httpStatus: 400,
          retryAfterSeconds: null,
          translationKey: 'Validation.Failed',
          messageArgs: const <Object?>['name'],
          traceId: 'lab-trace',
        );
      case LabScenario.serverError500:
        return DomainClientError(
          'Server error',
          TkwfErrorCodes.serverError,
          httpStatus: 500,
        );
      default:
        return DomainClientError(
          'Lab error',
          TkwfErrorCodes.unknown,
          httpStatus: 500,
        );
    }
  }

  Map<String, dynamic> _dataFor(
    String field,
    bool isRaw,
    Map<String, dynamic> variables,
  ) {
    final scenario = current;
    if (scenario == LabScenario.emptyPage) {
      return <String, dynamic>{
        field: labEmptyPaymentLogPage().toJson(),
      };
    }
    if (scenario == LabScenario.bigPage) {
      return <String, dynamic>{
        field: labBigPaymentLogPage().toJson(),
      };
    }

    switch (field) {
      case 'loginByPassword':
        final userName = variables['userName'];
        return <String, dynamic>{
          'loginByPassword':
              labLoginPayload(userName is String ? userName : 'lab'),
        };
      case 'loginByContext':
        final input = variables['input'];
        final userName = input is Map ? input['userName'] : null;
        return <String, dynamic>{
          'loginByContext':
              labLoginPayload(userName is String ? userName : 'lab'),
        };
      case 'requestChallenge':
        return <String, dynamic>{'requestChallenge': labChallengePayload()};
      case 'logout':
        return <String, dynamic>{
          'logout': <String, dynamic>{'success': true},
        };
      case 'ping':
        // Convenience `host.user.ping()` expects an object payload; the
        // schema-level `ping: Boolean!` is only used by the generated
        // SystemService and by REST metadata assertions.
        return <String, dynamic>{
          'ping': <String, dynamic>{
            'success': true,
            'isAuthenticated': true,
            'userName': 'lab',
            'sessionKey': 'lab-session',
          },
        };
      case 'paymentLog':
      case 'channelConfig':
        if (field == 'channelConfig') {
          return <String, dynamic>{
            'channelConfig': labChannelConfigPage().toJson(),
          };
        }
        final query =
            isRaw && requests.isNotEmpty ? (requests.last.query ?? '') : '';
        final pageTwo = query.contains('after: "MA=="');
        final rawFirst = RegExp(r'first:\s*(\d+)').firstMatch(query)?.group(1);
        final variableFirst = variables['first'];
        final pageSize = rawFirst != null
            ? int.parse(rawFirst)
            : (variableFirst is int ? variableFirst : 5);
        return <String, dynamic>{
          'paymentLog': labPaymentLogPage(
            page: pageTwo ? 2 : 1,
            pageSize: pageSize,
          ).toJson(),
        };
      case 'paymentLogDetail':
        return <String, dynamic>{
          'paymentLogDetail': labPaymentLog(1).toJson(),
        };
      case 'updatePaymentRemark':
        return <String, dynamic>{
          'updatePaymentRemark': labPaymentLog(
            variables['id'] is int ? variables['id'] as int : 1,
            remark: variables['remark'] as String?,
          ).toJson(),
        };
      default:
        return <String, dynamic>{};
    }
  }

  http.Response _httpResponse(Map<String, dynamic> body) {
    final status = body['_labStatus'] is int ? body['_labStatus'] as int : 200;
    final raw = body['_labRawBody'];
    final bodyText = raw is String ? raw : jsonEncode(body);
    final headers = <String, String>{'content-type': 'application/json'};
    if (status == 429) headers['retry-after'] = '2';
    if (status == 401) {
      if (current == LabScenario.authRequired401) {
        return http.Response('{"errorCode":"AUTH_REQUIRED"}', 401,
            headers: headers);
      }
      if (current == LabScenario.invalidCredentials401) {
        return http.Response('{"errorCode":"INVALID_CREDENTIALS"}', 401,
            headers: headers);
      }
      return http.Response('', 401, headers: headers);
    }
    if (status == 400) {
      return http.Response(
        jsonEncode(<String, dynamic>{
          'errorCode': 'INVALID_ARGUMENT',
          'title': 'Validation failed',
          'detail': 'name is required',
          'translationKey': 'Validation.Failed',
          'messageArgs': <String>['name'],
          'traceId': 'lab-trace',
        }),
        400,
        headers: headers,
      );
    }
    return http.Response(bodyText, status, headers: headers);
  }

  static String _fieldFromQuery(String query) {
    final match = RegExp(r'\{\s*([_A-Za-z][_0-9A-Za-z]*)').firstMatch(query);
    return match?.group(1) ?? '';
  }
}

/// Mock transport that counts `close()` calls (dispose assertions).
class LabCountingTransport extends TkwfMockTransport {
  LabCountingTransport(super.handler);

  int closeCount = 0;

  @override
  Future<void> close() async {
    closeCount++;
    await super.close();
  }
}
