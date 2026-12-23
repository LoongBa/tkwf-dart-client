import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

Map<String, dynamic> _loadVectors() {
  final file = File(
    '${findFixturesDir().path}${Platform.pathSeparator}cross-sdk-vectors.json',
  );
  return readJsonFile(file);
}

Map<String, dynamic> _errorSnapshot(DomainClientError error) {
  final snapshot = <String, dynamic>{
    'kind': 'error',
    'code': error.code,
  };
  final status = error.httpStatus;
  if (status != null) snapshot['httpStatus'] = status;
  final retryAfter = error.retryAfterSeconds;
  if (retryAfter != null) {
    snapshot['retryAfterSeconds'] = retryAfter == retryAfter.roundToDouble()
        ? retryAfter.toInt()
        : retryAfter;
  }
  final translationKey = error.translationKey;
  if (translationKey != null) snapshot['translationKey'] = translationKey;
  final messageArgs = error.messageArgs;
  if (messageArgs != null) snapshot['messageArgs'] = messageArgs;
  final traceId = error.traceId;
  if (traceId != null) snapshot['traceId'] = traceId;
  return snapshot;
}

Map<String, dynamic> _eventSnapshot(RpcEventData event) {
  final snapshot = <String, dynamic>{
    'name': event.name,
    'type': event.type,
    'data': event.data,
    'timestamp': event.timestamp,
  };
  if (event.triggeredBy != null) snapshot['triggeredBy'] = event.triggeredBy;
  if (event.correlationId != null) {
    snapshot['correlationId'] = event.correlationId;
  }
  return snapshot;
}

class _FixtureEntity {
  _FixtureEntity(this.id, this.userName);
  final int id;
  final String userName;
}

_FixtureEntity _decodeFixtureEntity(Object? node) {
  final map = tkwfDecodeMap(node, 'node');
  return _FixtureEntity(
    tkwfDecodeInt(map['id'], 'node.id'),
    tkwfDecodeString(map['userName'], 'node.userName'),
  );
}

class _FixtureQb extends QueryBuilderBase<_FixtureEntity> {
  _FixtureQb(super.context, String resolverField, List<String> defaults)
      : super(
          resolverField: resolverField,
          defaultFields: defaults,
          decodeEntity: _decodeFixtureEntity,
        );

  @override
  QueryBuilderBase<_FixtureEntity> newInstance() =>
      _FixtureQb(context, resolverField, defaultFields);
}

class _FixtureDelegate implements TkwfContextDelegate {
  _FixtureDelegate(this.transport);

  @override
  TkwfTransport transport;

  @override
  ({String? sessionKey, String? bearerToken}) resolveAuth() =>
      (sessionKey: null, bearerToken: null);

  @override
  Future<void> dispatchError(Object error) async {}
}

class _FixtureOperatorFields {}

final _fixtureOperatorFields = _FixtureOperatorFields();

Map<String, dynamic> _filterForStep(
  Map<String, dynamic> step,
  List<String> enumFields,
  List<String> decimalFields,
) {
  final field = step['field'] as String;
  final operator = step['operator'] as String;
  final hasValue = step.containsKey('value');
  final value = hasValue ? step['value'] : null;

  // v4.10.180: decimal fields go through typed DecimalFieldOperators so literal
  // validation/wrapping happens at predicate construction time.
  if (decimalFields.contains(field)) {
    final decimalOps = DecimalFieldOperators<_FixtureOperatorFields>(
      field,
      _fixtureOperatorFields,
    );
    final node = switch (operator) {
      'eq' => decimalOps.eq(value as String),
      'neq' => decimalOps.neq(value as String),
      'gt' => decimalOps.gt(value as String),
      'gte' => decimalOps.gte(value as String),
      'lt' => decimalOps.lt(value as String),
      'lte' => decimalOps.lte(value as String),
      'in' => decimalOps.inList((value as List<dynamic>).cast<String>()),
      'nin' => decimalOps.notInList((value as List<dynamic>).cast<String>()),
      'isNull' => decimalOps.isNull(),
      'isNotNull' => decimalOps.isNotNull(),
      _ =>
        throw ArgumentError('Unsupported decimal fixture operator: $operator'),
    };
    return node.toFilter();
  }

  // Enum fields go through the real typed EnumFieldOperators DSL so validation
  // and raw-literal wrapping happen at predicate-construction time.
  if (enumFields.contains(field)) {
    final enumOps = EnumFieldOperators<_FixtureOperatorFields, String>(
      field,
      _fixtureOperatorFields,
      (v) => v,
    );
    final node = switch (operator) {
      'eq' => enumOps.eq(value as String),
      'neq' => enumOps.neq(value as String),
      'in' => enumOps.inList((value as List<dynamic>).cast<String>()),
      'nin' => enumOps.notInList((value as List<dynamic>).cast<String>()),
      'isNull' => enumOps.isNull(),
      'isNotNull' => enumOps.isNotNull(),
      _ => throw ArgumentError('Unsupported enum fixture operator: $operator'),
    };
    return node.toFilter();
  }

  // Mirror the typed operator DSL: isNull/isNotNull/isFalse/isTrue compile to
  // eq/neq with null/bool literals in both SDKs.
  final compiledOperator = switch (operator) {
    'isNull' || 'isFalse' || 'isTrue' => 'eq',
    'isNotNull' => 'neq',
    _ => operator,
  };
  final compiledValue = switch (operator) {
    'isNull' || 'isNotNull' => null,
    'isFalse' => false,
    'isTrue' => true,
    _ => value,
  };
  return <String, dynamic>{
    field: <String, dynamic>{compiledOperator: compiledValue},
  };
}

// ── v4.10.173 CallOptions vectors ──────────────────────────────────────────

String? _tenantHeaderValue(http.BaseRequest request) {
  for (final entry in request.headers.entries) {
    if (entry.key.toLowerCase() == 'x-tenant-id') return entry.value;
  }
  return null;
}

void _runCallOptionsFixtureTests() {
  final vectors = _loadVectors();
  final callOptions = vectors['callOptions'] as Map<String, dynamic>;

  group('cross-sdk fixture: callOptions.timeoutValidation', () {
    for (final raw in callOptions['timeoutValidation'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        var calls = 0;
        final client = MockClient((_) async {
          calls++;
          return http.Response('{"data":{"ping":true}}', 200);
        });
        final transport = GraphQLTransport(TransportOptions(
          url: 'http://localhost/graphql',
          httpClient: client,
          retry: const TkwfRetryConfig(
            maxAttempts: 1,
            baseDelaySeconds: 0,
            maxDelaySeconds: 0,
            jitter: false,
            retryOn: <String>[],
          ),
        ));
        final preCancelled = vector['preCancelled'] == true;
        final cancelToken = TkwfCancelToken();
        if (preCancelled) cancelToken.cancel();
        final call = transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(
            timeoutMs: vector['timeoutMs'] as int,
            cancelToken: preCancelled ? cancelToken : null,
          ),
        ));
        final expectedCode = vector['expectedCode'] as String?;
        if (expectedCode == null) {
          expect(await call, <String, dynamic>{
            'data': <String, dynamic>{'ping': true},
          });
          expect(calls, 1);
        } else {
          await expectLater(
            call,
            throwsA(isA<DomainClientError>()
                .having((e) => e.code, 'code', expectedCode)),
          );
          expect(calls, 0);
        }
      });
    }
  });

  group('cross-sdk fixture: callOptions.tenantResolution', () {
    for (final raw in callOptions['tenantResolution'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        String? seenTenant;
        final client = MockClient((request) async {
          seenTenant = _tenantHeaderValue(request);
          return http.Response('{"data":{"ping":true}}', 200);
        });
        final transport = GraphQLTransport(TransportOptions(
          url: 'http://localhost/graphql',
          httpClient: client,
          tenantId: vector['hostTenantId'],
          tenantIdProvider: vector['providerConfigured'] == true
              ? () => vector['providerResult']
              : null,
        ));
        final call = vector['call'] as Map<String, dynamic>;
        final mode = call['mode'] as String;
        final TenantScopeValue? tenantId = switch (mode) {
          'suppress' => const TenantSuppress(),
          'specific' => TenantSpecific(call['value'] as String),
          _ => null,
        };
        await transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(tenantId: tenantId),
        ));
        expect(seenTenant, vector['expected']);
      });
    }

    test(
        'call tenant override beats Zone override; null/TenantInherit inherit Zone',
        () async {
      final seen = <String?>[];
      final client = MockClient((request) async {
        seen.add(_tenantHeaderValue(request));
        return http.Response('{"data":{"ping":true}}', 200);
      });
      final transport = GraphQLTransport(TransportOptions(
        url: 'http://localhost/graphql',
        httpClient: client,
        tenantId: 'host-tenant',
      ));
      await TkwfTenantScope.runWithTenant('zone-tenant', () async {
        await transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(
            tenantId: const TenantSpecific('call-tenant'),
          ),
        ));
        await transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(tenantId: const TenantSuppress()),
        ));
        await transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: const TkwfCallOptions(),
        ));
        await transport.execute(TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(tenantId: const TenantInherit()),
        ));
        await TkwfTenantScope.runWithTenantValue(
          const TenantSuppress(),
          () async {
            await transport.execute(TkwfRequest(
              field: 'ping',
              kind: TkwfOperationKind.query,
              callOptions: TkwfCallOptions(tenantId: const TenantInherit()),
            ));
          },
        );
      });
      // explicit TenantInherit outside Zone -> host static
      await transport.execute(TkwfRequest(
        field: 'ping',
        kind: TkwfOperationKind.query,
        callOptions: TkwfCallOptions(tenantId: const TenantInherit()),
      ));
      expect(
        seen,
        <String?>[
          'call-tenant',
          null,
          'zone-tenant',
          'zone-tenant',
          null,
          'host-tenant',
        ],
      );
    });
  });

  group('cross-sdk fixture: callOptions.timeoutAndCancel', () {
    for (final raw in callOptions['timeoutAndCancel'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        fakeAsync((async) {
          final mode = vector['mode'] as String;
          final backoff = mode.endsWith('-backoff');
          var calls = 0;
          final client = MockClient((request) {
            calls++;
            if (backoff) {
              return Future<http.Response>.value(
                http.Response('{}', 503),
              );
            }
            return Completer<http.Response>().future;
          });
          final transport = GraphQLTransport(TransportOptions(
            url: 'http://localhost/graphql',
            httpClient: client,
            retry: const TkwfRetryConfig(
              maxAttempts: 3,
              baseDelaySeconds: 1,
              maxDelaySeconds: 10,
              jitter: false,
              retryOn: <String>['NETWORK_ERROR', 'SERVER_ERROR'],
            ),
          ));
          final token = TkwfCancelToken();
          final cancels = mode.startsWith('cancel');
          if (cancels) {
            Timer(
              Duration(milliseconds: vector['cancelAfterMs'] as int),
              () => token
                  .cancel((vector['cancelReason'] as String?) ?? 'cancelled'),
            );
          }
          Object? caught;
          transport
              .execute(TkwfRequest(
            field: 'ping',
            kind: TkwfOperationKind.query,
            callOptions: TkwfCallOptions(
              cancelToken: cancels ? token : null,
              timeoutMs: vector['timeoutMs'] as int,
            ),
          ))
              .then((_) {}, onError: (Object e) {
            caught = e;
          });
          final waitMs = cancels
              ? vector['cancelAfterMs'] as int
              : vector['timeoutMs'] as int;
          async.elapse(Duration(milliseconds: waitMs + 1));
          async.flushMicrotasks();
          expect(caught, isA<DomainClientError>());
          expect((caught as DomainClientError).code, vector['expectedCode']);
          expect(calls, vector['expectedCalls']);
          expect(async.pendingTimers, isEmpty);
        });
      });
    }
  });
}

// ── v4.10.185 (B-30/C-33) host convenience methods CallOptions vectors ─────

class _FixtureCrypto implements TkwfCryptoApi {
  _FixtureCrypto(this.delayMs);

  final int delayMs;

  @override
  Future<List<int>> pbkdf2(
      String password, String saltHex, int iterations) async {
    if (delayMs > 0) {
      await Future<void>.delayed(Duration(milliseconds: delayMs));
    }
    return List<int>.filled(32, 0);
  }

  @override
  Future<String> hmac(List<int> keyBytes, String tokenBase64) async =>
      'deadbeef';

  @override
  String randomSalt() => '00';

  @override
  String randomCodeVerifier() => 'v' * 43;

  @override
  String bytesToHex(List<int> bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  @override
  List<int> hexToBytes(String hex) => const [];

  @override
  List<int> base64ToBytes(String base64) => const [];
}

void _runHostCallOptionsFixtureTests() {
  final vectors = _loadVectors();
  final hostCallOptions = vectors['hostCallOptions'] as Map<String, dynamic>;
  final cases = hostCallOptions['cases'] as List<dynamic>;

  group('cross-sdk fixture: hostCallOptions', () {
    test('hostCallOptions fixture has all 9 cases', () {
      expect(cases.length, 9);
    });
    for (final raw in cases) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        var requests = 0;
        String? seenTenant;
        var secureStep = 0;
        final transportMode = vector['transport'] as String;
        final globalErrors = <DomainClientError>[];

        final client = MockClient((request) async {
          requests++;
          final tenant = _tenantHeaderValue(request);
          if (tenant != null) seenTenant = tenant;
          if (transportMode == 'hang') {
            return Completer<http.Response>().future;
          }
          if (transportMode == 'secure') {
            secureStep++;
            if (secureStep == 1) {
              return http.Response(
                '{"data":{"requestChallenge":{"challengeToken":"Y3Q=","salt":"00112233445566778899aabbccddeeff","iterations":1000}}}',
                200,
              );
            }
            return http.Response(
              '{"data":{"loginByContext":{"success":true,"sessionKey":"sk","userName":"fixture"}}}',
              200,
            );
          }
          if (transportMode == 'register') {
            return http.Response(
              '{"data":{"registerSecure":{"success":true}}}',
              200,
            );
          }
          return http.Response(
            '{"data":{"loginByPassword":{"success":true,"sessionKey":"sk","userName":"fixture"}}}',
            200,
          );
        });

        final host = TkwfHost.init(
          storageKey: 'fixture-host-call-options',
          contracts: emptyContracts(),
          options: TkwfOptions(
            endpoint: 'http://localhost/graphql',
            storage: RecordingStorage(),
            httpClient: client,
            useSecureLogin: vector['entry'] == 'loginAsSecure',
            tenantId: vector['hostTenantId'],
            onGlobalError: globalErrors.add,
            retry: const TkwfRetryConfig(
              maxAttempts: 1,
              baseDelaySeconds: 0,
              maxDelaySeconds: 0,
              jitter: false,
              retryOn: <String>[],
            ),
          ),
        );

        try {
          final timeoutMs = vector['timeoutMs'] as int?;
          final TenantScopeValue? tenantOverride = switch (
              vector['tenantMode'] as String?) {
            'specific' => TenantSpecific(vector['tenantValue'] as String),
            'suppress' => const TenantSuppress(),
            _ => null,
          };
          TkwfCancelToken? preCancelled;
          if (vector['preCancelled'] == true) {
            preCancelled = TkwfCancelToken()..cancel();
          }
          final callOptions = TkwfCallOptions(
            cancelToken: preCancelled,
            timeoutMs: timeoutMs,
            tenantId: tenantOverride,
          );

          final phases = <String>[];
          String outcome = 'success';
          String? errorCode;
          try {
            final entry = vector['entry'] as String;
            final crypto = _FixtureCrypto(vector['cryptoDelayMs'] as int? ?? 0);
            if (entry == 'secureLogin') {
              await host.guest.loginSecure(
                'fixture',
                'secret',
                options: callOptions,
                crypto: crypto,
                iterations: 1000,
                onProgress: phases.add,
              );
            } else if (entry == 'registerSecure') {
              await host.guest.registerSecure(
                'fixture',
                'secret',
                options: callOptions,
                crypto: crypto,
                iterations: 1000,
              );
            } else if (entry == 'loginAsSecure') {
              await host.guest.loginAs(
                userName: 'fixture',
                password: 'secret',
                options: callOptions,
                crypto: crypto,
                iterations: 1000,
                onProgress: phases.add,
              );
            } else {
              await host.guest.loginAs(
                userName: 'fixture',
                password: 'secret',
                options: callOptions,
              );
            }
          } on DomainClientError catch (err) {
            outcome = 'error';
            errorCode = err.code;
          }

          final expected = vector['expected'] as Map<String, dynamic>;
          expect(outcome, expected['outcome']);
          expect(errorCode, expected['code']);
          expect(seenTenant, expected['observedTenantId']);
          final expectedRequests = expected['requests'] as int?;
          if (expectedRequests != null) {
            expect(requests, expectedRequests);
          }
          final expectedPhases = expected['progressPhases'] as List<dynamic>?;
          if (expectedPhases != null) {
            expect(phases, expectedPhases.cast<String>());
          }
          if (outcome == 'error' && errorCode != null) {
            expect(
              globalErrors.map((e) => e.code),
              contains(errorCode),
              reason: 'host method errors must be routed to onGlobalError',
            );
          }
        } finally {
          await host.dispose();
        }
      });
    }
  });
}

void main() {
  final vectors = _loadVectors();
  _runCallOptionsFixtureTests();
  _runHostCallOptionsFixtureTests();

  group('cross-sdk fixture: version', () {
    test('fixtureVersion is 6', () {
      expect(vectors['fixtureVersion'], 6);
    });
  });

  group('cross-sdk fixture: errorMappings', () {
    for (final raw in vectors['errorMappings'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final status = vector['status'] as int;
        final body = vector['responseBody'] as String?;
        final errors = vector['graphqlErrors'] as List<dynamic>?;
        expect(
          toErrorCode(status, graphqlErrors: errors, responseBody: body),
          vector['expected'] as String,
        );
      });
    }
  });

  group('cross-sdk fixture: events', () {
    final events = vectors['events'] as Map<String, dynamic>;
    for (final raw in events['parseCases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final parsed = parseRpcEventEnvelope(vector['raw']);
        expect(parsed.map(_eventSnapshot).toList(), vector['expected']);
      });
    }
    for (final raw in events['busCases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final parsed = parseRpcEventEnvelope(<String, dynamic>{
          'events': vector['events'],
        });
        final bus = TkwfEventBus();
        var throwingCalls = 0;
        var recordingCalls = 0;
        final unsubscribeThrowing = bus.on(vector['eventName'] as String, (_) {
          throwingCalls++;
          throw StateError('expected handler failure');
        });
        final unsubscribeRecording = bus.on(vector['eventName'] as String, (_) {
          recordingCalls++;
        });
        for (final event in parsed) {
          bus.emit(event);
        }
        expect(
          <String, int>{
            'throwingCalls': throwingCalls,
            'recordingCalls': recordingCalls,
          },
          <String, int>{
            'throwingCalls': vector['expectedThrowingCalls'] as int,
            'recordingCalls': vector['expectedRecordingCalls'] as int,
          },
        );
        unsubscribeThrowing();
        unsubscribeRecording();
        for (final event in parsed) {
          bus.emit(event);
        }
        expect(
          <String, int>{
            'throwingCalls': throwingCalls,
            'recordingCalls': recordingCalls,
          },
          <String, int>{
            'throwingCalls': vector['expectedThrowingCalls'] as int,
            'recordingCalls': vector['expectedRecordingCalls'] as int,
          },
        );
      });
    }
  });

  group('cross-sdk fixture: retry', () {
    for (final raw in vectors['retry'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () {
        final error = DomainClientError(
          'fixture',
          vector['code'] as String,
        );
        final kind = vector['kind'] == 'mutation'
            ? TkwfOperationKind.mutation
            : TkwfOperationKind.query;
        final variables = vector['variables'] as Map<String, dynamic>?;
        final directKey = vector['idempotencyKey'] as String?;
        final ctx = RequestContext(
          field: 'fixture',
          type: kind,
          variables: variables,
          callOptions: directKey == null
              ? null
              : TkwfCallOptions(idempotencyKey: directKey),
          timestamp: '',
        );
        expect(
          BaseHttpTransport.isOperationRetryable(
            error,
            ctx,
            vector['retryMutations'] as bool,
          ),
          vector['expected'] as bool,
        );
      });
    }
  });

  group('cross-sdk fixture: transport', () {
    final retry = const TkwfRetryConfig(
      maxAttempts: 1,
      baseDelaySeconds: 0,
      maxDelaySeconds: 0,
      jitter: false,
    );

    for (final raw in vectors['transport'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        final operation = vector['operation'] as Map<String, dynamic>;
        final expectedDocument = vector['expectedDocument'] as String;
        final networkError = vector['networkError'] == true;
        final response = vector['response'] as Map<String, dynamic>?;
        final requestBodies = <Map<String, dynamic>>[];

        final client = MockClient((request) async {
          expect(request.method, 'POST');
          final payload = jsonDecode(utf8.decode(request.bodyBytes))
              as Map<String, dynamic>;
          requestBodies.add(payload);
          expect(payload['query'], expectedDocument);
          if (networkError) {
            throw http.ClientException('connection refused', request.url);
          }
          final responseMap = response!;
          final headers = <String, String>{
            for (final entry
                in (responseMap['headers'] as Map<String, dynamic>? ?? {})
                    .entries)
              entry.key: entry.value as String,
          };
          return http.Response.bytes(
            utf8.encode(responseMap['body'] as String),
            responseMap['status'] as int,
            headers: headers,
          );
        });

        final transport = GraphQLTransport(TransportOptions(
          url: 'http://localhost/graphql',
          httpClient: client,
          retry: retry,
        ));

        final variables = operation['variables'] as Map<String, dynamic>?;
        final kind = operation['kind'] == 'mutation'
            ? TkwfOperationKind.mutation
            : TkwfOperationKind.query;
        final request = TkwfRequest(
          field: operation['field'] as String,
          kind: kind,
          variables: variables,
          selection: operation['selection'] as String?,
        );

        final expected = vector['expected'] as Map<String, dynamic>;
        Map<String, dynamic> actual;
        try {
          final body = await transport.execute(request);
          actual = <String, dynamic>{
            'kind': 'success',
            'data': body['data'],
          };
        } on DomainClientError catch (error) {
          actual = _errorSnapshot(error);
        }

        expect(actual, expected);
        expect(requestBodies, hasLength(1));
        if (variables != null) {
          expect(requestBodies.single['variables'], variables);
        }
        await transport.close();
      });
    }
  });

  group('cross-sdk fixture: queryBuilder', () {
    final qbConfig = vectors['queryBuilder'] as Map<String, dynamic>;
    final resolverField = qbConfig['resolverField'] as String;
    final defaults =
        (qbConfig['defaultFields'] as List<dynamic>).cast<String>().toList();
    final enumFields =
        (qbConfig['enumFields'] as List<dynamic>?)?.cast<String>().toList() ??
            const <String>[];
    final decimalFields = (qbConfig['decimalFields'] as List<dynamic>?)
            ?.cast<String>()
            .toList() ??
        const <String>[];

    for (final raw in qbConfig['cases'] as List<dynamic>) {
      final vector = raw as Map<String, dynamic>;
      test(vector['name'] as String, () async {
        final documents = <String>[];
        final pageResponse = vector['pageResponse'] as Map<String, dynamic>?;
        final transport = TkwfMockTransport((request) async {
          final query = request.variables?['query'];
          if (query is String) documents.add(query);
          // 响应按请求 selection 回填：query 未选 pageInfo 时不得凭空返回 pageInfo。
          final response = pageResponse == null
              ? <String, dynamic>{}
              : Map<String, dynamic>.from(pageResponse);
          if (pageResponse != null &&
              (query is! String || !query.contains('pageInfo'))) {
            response.remove('pageInfo');
          }
          return <String, dynamic>{
            'data': <String, dynamic>{
              'mockEntity': response,
            },
          };
        });
        final delegate = _FixtureDelegate(transport);
        final builder =
            _FixtureQb(TkwfContext(delegate), resolverField, defaults);
        final steps =
            (vector['steps'] as List<dynamic>).cast<Map<String, dynamic>>();
        final expectedError = vector['expectedError'] as Map<String, dynamic>?;
        TkwfPagedResponse<_FixtureEntity>? firstPage;

        Future<void> runStep(Map<String, dynamic> step) async {
          final op = step['op'] as String;
          switch (op) {
            case 'where':
              builder.addPredicateFilter(
                  _filterForStep(step, enumFields, decimalFields));
            case 'orderBy':
              builder.applyOrderByField(
                step['field'] as String,
                step['direction'] as String,
              );
            case 'thenBy':
              builder.applyThenByField(
                step['field'] as String,
                step['direction'] as String,
              );
            case 'select':
              builder.setSelectedFields(
                (step['fields'] as List<dynamic>).cast<String>(),
              );
            case 'page':
              builder.applyPage(step['number'] as int, step['size'] as int);
            case 'take':
              builder.applyTake(step['count'] as int);
            case 'nextPage':
              builder.advancePage(step['size'] as int?);
            case 'toPage':
              final page = await builder.executePage();
              firstPage ??= page;
            default:
              fail('Unsupported fixture step: $op');
          }
        }

        if (expectedError != null) {
          DomainClientError? caught;
          try {
            for (final step in steps) {
              await runStep(step);
            }
          } on DomainClientError catch (error) {
            caught = error;
          }
          expect(caught, isNotNull);
          expect(caught!.code, expectedError['code']);
          expect(documents, isEmpty);
          return;
        }

        for (final step in steps) {
          await runStep(step);
        }

        final expectedDocuments = vector['expectedDocuments'] as List<dynamic>?;
        if (expectedDocuments != null) {
          expect(documents, expectedDocuments.cast<String>());
          final expectedFirst =
              vector['expectedFirstPage'] as Map<String, dynamic>;
          final first = firstPage;
          expect(first, isNotNull);
          expect(first!.pageNumber, expectedFirst['pageNumber']);
          expect(first.pageSize, expectedFirst['pageSize']);
          expect(first.totalCount, expectedFirst['totalCount']);
          expect(first.items.length, expectedFirst['itemCount']);
          expect(first.pageInfo?.endCursor, expectedFirst['endCursor']);
          expect(first.pageInfo?.hasNextPage, expectedFirst['hasNextPage']);
          return;
        }

        final expectedDocument = vector['expectedDocument'] as String?;
        if (expectedDocument != null) {
          expect(builder.compileGraphQL(), expectedDocument);
        }
        final expectedCount = vector['expectedCountDocument'] as String?;
        if (expectedCount != null) {
          expect(builder.compileGraphQLCountMode(), expectedCount);
        }
        expect(documents, isEmpty);
      });
    }
  });
}
