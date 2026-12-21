import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

const String _url = 'https://example.test/graphql';

http.Response _jsonResponse(
  Object? body, {
  int status = 200,
  Map<String, String> headers = const {},
}) {
  return http.Response.bytes(
    utf8.encode(jsonEncode(body)),
    status,
    headers: {
      'content-type': 'application/json; charset=utf-8',
      ...headers,
    },
  );
}

http.Response _textResponse(
  String body, {
  int status = 200,
  Map<String, String> headers = const {},
}) {
  return http.Response.bytes(
    utf8.encode(body),
    status,
    headers: {
      'content-type': 'application/json; charset=utf-8',
      ...headers,
    },
  );
}

const TkwfRetryConfig _noRetry = TkwfRetryConfig(maxAttempts: 1);

GraphQLTransport _graphQlTransport(
  Future<http.Response> Function(http.Request request) handler, {
  TkwfRetryConfig retry = _noRetry,
  TkwfSignHandler? signHandler,
  TkwfRequestInterceptor? onRequest,
  TkwfResponseInterceptor? onResponse,
  Object? tenantId,
  Object? Function()? tenantIdProvider,
  Object? httpClient,
}) {
  return GraphQLTransport(TransportOptions(
    url: _url,
    retry: retry,
    signHandler: signHandler,
    onRequest: onRequest,
    onResponse: onResponse,
    tenantId: tenantId,
    tenantIdProvider: tenantIdProvider,
    httpClient: httpClient ?? MockClient(handler),
  ));
}

class _HeaderTransport extends BaseHttpTransport {
  _HeaderTransport(super.options);

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) {
    throw UnimplementedError();
  }

  @override
  Map<String, dynamic> parseResponse(Object? json, int status) {
    return json is Map ? Map<String, dynamic>.from(json) : <String, dynamic>{};
  }

  Future<Map<String, dynamic>> sendWithHeaders(
    Map<String, String> headers, {
    String? body,
  }) {
    return executeHttp(
      (
        url: options.url,
        method: 'POST',
        headers: headers,
        body: body ?? '{}',
      ),
      RequestContext(
        field: 'raw',
        type: TkwfOperationKind.query,
        timestamp: DateTime.now().toUtc().toIso8601String(),
      ),
    );
  }
}

class _TrackingClient extends http.BaseClient {
  _TrackingClient(this.inner);

  final http.Client inner;
  int closeCount = 0;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      inner.send(request);

  @override
  void close() {
    closeCount++;
    super.close();
  }
}

void main() {
  group('GraphQLTransport document construction', () {
    test('builds query/mutation documents with variables and selection',
        () async {
      late http.Request captured;
      final transport = _graphQlTransport((request) async {
        captured = request;
        return _jsonResponse({
          'data': {'me': 'ok'}
        });
      });
      final result = await transport.execute(TkwfRequest(
        field: 'me',
        kind: TkwfOperationKind.query,
        variables: {
          'id': 1,
          'flag': true,
          'name': 'a',
          'ids': [1, 2],
          'meta': {'a': 1},
          'ratio': 1.5,
          'whole': 2.0,
          'none': null,
        },
        variableTypes: const {'meta': 'JSON', 'none': 'String!'},
        selection: 'id name',
        sessionKey: 'sk_1',
      ));
      expect(result, {
        'data': {'me': 'ok'}
      });
      expect(captured.method, 'POST');
      expect(captured.url.toString(), _url);
      expect(captured.headers['content-type'], startsWith('application/json'));
      expect(captured.headers['X-Session-Key'], 'sk_1');
      expect(captured.headers.containsKey('Authorization'), isFalse);

      final payload = jsonDecode(captured.body) as Map<String, dynamic>;
      expect(
        payload['query'],
        'query(\$id: Int!, \$flag: Boolean!, \$name: String!, \$ids: [Int!], '
        '\$meta: JSON, \$ratio: Float!, \$whole: Int!, \$none: String!) '
        '{ me(id: \$id, flag: \$flag, name: \$name, ids: \$ids, '
        'meta: \$meta, ratio: \$ratio, whole: \$whole, none: \$none) '
        '{ id name } }',
      );
      expect(payload['variables'], {
        'id': 1,
        'flag': true,
        'name': 'a',
        'ids': [1, 2],
        'meta': {'a': 1},
        'ratio': 1.5,
        'whole': 2.0,
        'none': null,
      });
    });

    test('honours variableTypes and omits variables for empty documents',
        () async {
      final bodies = <Map<String, dynamic>>[];
      final transport = _graphQlTransport((request) async {
        bodies.add(jsonDecode(request.body) as Map<String, dynamic>);
        return _jsonResponse({'data': {}});
      });
      await transport.execute(TkwfRequest(
        field: 'createItem',
        kind: TkwfOperationKind.mutation,
        variables: {
          'input': {'name': 'x'}
        },
        variableTypes: {'input': 'CreateItemInput!'},
        selection: 'id',
      ));
      await transport.execute(const TkwfRequest(
        field: 'logout',
        kind: TkwfOperationKind.mutation,
        selection: 'success',
      ));
      expect(
        bodies[0]['query'],
        'mutation(\$input: CreateItemInput!) '
        '{ createItem(input: \$input) { id } }',
      );
      expect(bodies[0]['variables'], {
        'input': {'name': 'x'}
      });
      expect(bodies[1]['query'], 'mutation { logout { success } }');
      expect(bodies[1].containsKey('variables'), isFalse);
    });

    test('rejects requests carrying both sessionKey and bearerToken (m-4)',
        () async {
      var calls = 0;
      final transport = _graphQlTransport((_) async {
        calls++;
        return _jsonResponse({'data': {}});
      });
      for (final call in <Future<Object?> Function()>[
        () => transport.execute(const TkwfRequest(
              field: 'me',
              kind: TkwfOperationKind.query,
              sessionKey: 'sk',
              bearerToken: ' jwt ',
            )),
        () => transport.executeRawGraphQL(
              'query { me }',
              sessionKey: 'sk',
              bearerToken: 'jwt',
            ),
        // N-3: whitespace-only credentials fail loud instead of slipping past
        // the trim-based mutex check and emitting a blank header.
        () => transport.execute(const TkwfRequest(
              field: 'me',
              kind: TkwfOperationKind.query,
              sessionKey: '   ',
            )),
        () => transport.executeRawGraphQL(
              'query { me }',
              bearerToken: '  ',
            ),
      ]) {
        await expectLater(
          Future<Object?>.sync(call),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
        );
      }
      expect(calls, 0);
    });

    test('rejects untyped null/Map/list-with-null variables (m-5)', () async {
      var calls = 0;
      final transport = _graphQlTransport((_) async {
        calls++;
        return _jsonResponse({'data': {}});
      });
      final invalid = <Map<String, Object?>>[
        {'x': null},
        {
          'input': {'a': 1}
        },
        {
          'ids': [1, null]
        },
        {
          'items': [
            {'a': 1}
          ]
        },
        // N-4: nested lists require explicit variableTypes (no heuristic shape).
        {
          'nested': [
            [1]
          ]
        },
        {
          'nestedNull': [
            [null]
          ]
        },
      ];
      for (final variables in invalid) {
        final key = variables.keys.single;
        await expectLater(
          Future<Object?>.sync(() => transport.execute(TkwfRequest(
                field: 'me',
                kind: TkwfOperationKind.query,
                variables: variables,
              ))),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message', contains('"\$$key"'))),
          reason: 'variables=$variables',
        );
      }
      expect(calls, 0);

      // Explicit variableTypes lift the restriction.
      await transport.execute(TkwfRequest(
        field: 'me',
        kind: TkwfOperationKind.query,
        variables: {
          'input': {'a': 1}
        },
        variableTypes: const {'input': 'JSON'},
      ));
      expect(calls, 1);
    });

    test('rejects invalid endpoint URLs without sending or retrying (m-3)',
        () async {
      for (final url in <String>[
        '/graphql',
        'ftp://example.test/graphql',
        'https:///graphql',
        'not a url',
      ]) {
        var calls = 0;
        final transport = GraphQLTransport(TransportOptions(
          url: url,
          // N-2: even when misconfigured retryOn lists non-transient codes,
          // INVALID_ARGUMENT endpoint errors never retry.
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0,
            retryOn: ['INVALID_ARGUMENT', 'CANCELLED'],
          ),
          httpClient: MockClient((_) async {
            calls++;
            return _jsonResponse({'data': {}});
          }),
        ));
        await expectLater(
          transport.execute(
            const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
          ),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message', contains('Invalid'))),
          reason: 'url=$url',
        );
        expect(calls, 0, reason: 'url=$url');
      }
    });

    test('non-network failures are rethrown, not mapped to NETWORK_ERROR (m-3)',
        () async {
      var calls = 0;
      final transport = _graphQlTransport((_) async {
        calls++;
        throw StateError('boom');
      });
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<StateError>()),
      );
      expect(calls, 1);
    });

    test('inferGraphQLType covers primitives, lists, maps and strings', () {
      expect(inferGraphQLType(null), 'String!');
      expect(inferGraphQLType(true), 'Boolean!');
      expect(inferGraphQLType(1), 'Int!');
      expect(inferGraphQLType(2.0), 'Int!');
      expect(inferGraphQLType(2.5), 'Float!');
      expect(inferGraphQLType('s'), 'String!');
      expect(inferGraphQLType(<Object?>[]), '[String!]');
      expect(inferGraphQLType([1, 2]), '[Int!]');
      expect(inferGraphQLType(<String, Object?>{}), 'JSON');
      expect(inferGraphQLType(DateTime.utc(2024)), 'String!');
    });

    test('empty session/bearer values are not sent as headers', () async {
      late http.Request captured;
      final transport = _graphQlTransport((request) async {
        captured = request;
        return _jsonResponse({'data': {}});
      });
      await transport.execute(const TkwfRequest(
        field: 'ping',
        kind: TkwfOperationKind.mutation,
        sessionKey: '',
        bearerToken: '',
      ));
      expect(captured.headers.containsKey('X-Session-Key'), isFalse);
      expect(captured.headers.containsKey('Authorization'), isFalse);
    });
  });

  group('GraphQLTransport HTTP error handling', () {
    test('401 maps body errorCode with messages and envelope metadata',
        () async {
      Future<DomainClientError> run(Map<String, Object?> body) async {
        final transport = _graphQlTransport((_) async {
          return _jsonResponse(body, status: 401);
        });
        try {
          await transport.execute(
            const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
          );
          fail('expected DomainClientError');
        } on DomainClientError catch (err) {
          return err;
        }
      }

      final authRequired = await run({
        'errorCode': 'AUTH_REQUIRED',
        'translationKey': 'Errors.Auth',
        'messageArgs': ['a', 1],
        'traceId': 'tr-1',
      });
      expect(authRequired.code, TkwfErrorCodes.authRequired);
      expect(authRequired.httpStatus, 401);
      expect(authRequired.message, '未登录或会话已过期');
      expect(authRequired.translationKey, 'Errors.Auth');
      expect(authRequired.messageArgs, ['a', 1]);
      expect(authRequired.traceId, 'tr-1');
      expect(authRequired.details, isA<Map>());

      final authFailed = await run({'errorCode': 'AUTH_FAILED'});
      expect(authFailed.code, TkwfErrorCodes.authFailed);
      expect(authFailed.message, '登录失败，用户名或密码错误');

      final invalid = await run({'errorCode': 'INVALID_CREDENTIALS'});
      expect(invalid.code, TkwfErrorCodes.invalidCredentials);
      expect(invalid.message, '登录失败，用户名或密码错误');

      final expired = await run({'errorCode': 'SOMETHING_ELSE'});
      expect(expired.code, 'SOMETHING_ELSE');
      expect(expired.message, 'Session expired');
    });

    test('401 without JSON body defaults to AUTH_EXPIRED', () async {
      final transport = _graphQlTransport((_) async {
        return _textResponse('unauthorized', status: 401);
      });
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.authExpired)
            .having((e) => e.message, 'message', 'Session expired')
            .having((e) => e.httpStatus, 'httpStatus', 401)),
      );
    });

    test('429 carries Retry-After seconds and body retryAfterSeconds',
        () async {
      final fromHeader = _graphQlTransport((_) async {
        return _jsonResponse(
          {'errorCode': 'RATE_LIMITED', 'traceId': 't-429'},
          status: 429,
          headers: {'retry-after': '12'},
        );
      });
      await expectLater(
        fromHeader.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.rateLimited)
            .having((e) => e.httpStatus, 'httpStatus', 429)
            .having((e) => e.message, 'message', 'Rate limited')
            .having((e) => e.retryAfterSeconds, 'retryAfterSeconds', 12)
            .having((e) => e.traceId, 'traceId', 't-429')),
      );

      final fromBody = _graphQlTransport((_) async {
        return _jsonResponse(
          {'retryAfterSeconds': 5},
          status: 429,
          headers: {'retry-after': '60'},
        );
      });
      await expectLater(
        fromBody.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.retryAfterSeconds, 'retryAfterSeconds', 5)),
      );

      // m-8: header lookup is case-insensitive even for custom clients.
      final upper = _graphQlTransport((_) async {
        return http.Response.bytes(
          utf8.encode(jsonEncode({'errorCode': 'RATE_LIMITED'})),
          429,
          headers: {
            'content-type': 'application/json; charset=utf-8',
            'RETRY-AFTER': '17',
          },
        );
      });
      await expectLater(
        upper.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.rateLimited)
            .having((e) => e.retryAfterSeconds, 'retryAfterSeconds', 17)),
      );

      final pastDate = _graphQlTransport((_) async {
        return http.Response.bytes(
          utf8.encode(jsonEncode({'errorCode': 'RATE_LIMITED'})),
          429,
          headers: {
            'content-type': 'application/json; charset=utf-8',
            'Retry-After': 'Wed, 21 Oct 2015 07:28:00 GMT',
          },
        );
      });
      await expectLater(
        pastDate.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.retryAfterSeconds, 'retryAfterSeconds', 0)),
      );
    });

    test('non-2xx status maps code, HTTP message and metadata', () async {
      Future<DomainClientError> run(int status, String body) async {
        final transport = _graphQlTransport((_) async {
          return _textResponse(body, status: status);
        });
        try {
          await transport.execute(
            const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
          );
          fail('expected DomainClientError');
        } on DomainClientError catch (err) {
          return err;
        }
      }

      final forbidden = await run(
        403,
        '{"errorCode":"FORBIDDEN","translationKey":"Errors.No","messageArgs":[1],"traceId":"t-403"}',
      );
      expect(forbidden.code, TkwfErrorCodes.forbidden);
      expect(forbidden.httpStatus, 403);
      expect(forbidden.message, 'HTTP 403');
      expect(forbidden.translationKey, 'Errors.No');
      expect(forbidden.messageArgs, [1]);
      expect(forbidden.traceId, 't-403');
      expect((forbidden.details as Map)['errorCode'], 'FORBIDDEN');

      expect((await run(404, '{}')).code, TkwfErrorCodes.notFound);
      expect((await run(409, '{}')).code, TkwfErrorCodes.conflict);
      expect((await run(408, '{}')).code, TkwfErrorCodes.timeout);
      expect((await run(504, '{}')).code, TkwfErrorCodes.timeout);
      expect((await run(500, '{}')).code, TkwfErrorCodes.serverError);
      expect((await run(400, '{"errorCode":"INVALID_ARGUMENT"}')).code,
          TkwfErrorCodes.invalidArgument);
      expect((await run(422, '{"errorCode":"ACCOUNT_FROZEN"}')).code,
          'ACCOUNT_FROZEN');
      expect((await run(418, 'not-json')).code, TkwfErrorCodes.unknown);
    });

    test('successful non-JSON or empty bodies', () async {
      final invalidJson = _graphQlTransport((_) async {
        return _textResponse('not-json', status: 200);
      });
      await expectLater(
        invalidJson.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.unknown)
            .having((e) => e.message, 'message', 'Invalid JSON response')
            .having((e) => e.httpStatus, 'httpStatus', 200)
            .having((e) => e.cause, 'cause', isA<FormatException>())),
      );

      final empty = _graphQlTransport((_) async {
        return _textResponse('', status: 200);
      });
      expect(
        await empty.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        <String, dynamic>{},
      );
    });

    test('malformed GraphQL response shape is rejected', () async {
      final transport = _graphQlTransport((_) async {
        return _jsonResponse([1, 2], status: 200);
      });
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', 'Malformed GraphQL response')
            .having((e) => e.httpStatus, 'httpStatus', 200)),
      );
    });

    test('GraphQL errors map via extensions.code with envelope metadata',
        () async {
      final transport = _graphQlTransport((_) async {
        return _jsonResponse({
          'errors': [
            {
              'message': 'Denied',
              'extensions': {
                'code': 'FORBIDDEN',
                'translationKey': 'Errors.No',
                'messageArgs': [1, 'x'],
                'traceId': 't-gql',
              },
            }
          ]
        }, status: 200);
      });
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.forbidden)
            .having((e) => e.message, 'message', 'Denied')
            .having((e) => e.httpStatus, 'httpStatus', 200)
            .having((e) => e.translationKey, 'translationKey', 'Errors.No')
            .having((e) => e.messageArgs, 'messageArgs', [1, 'x'])
            .having((e) => e.traceId, 'traceId', 't-gql')
            .having((e) => e.details, 'details', isA<List>())),
      );
    });

    test('GraphQL error fallbacks: non-map first error and empty errors list',
        () async {
      final fallback = _graphQlTransport((_) async {
        return _jsonResponse({
          'errors': ['plain']
        });
      });
      await expectLater(
        fallback.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.message, 'message', 'GraphQL error')
            .having((e) => e.code, 'code', TkwfErrorCodes.unknown)),
      );

      final emptyErrors = _graphQlTransport((_) async {
        return _jsonResponse({
          'data': {'me': 'ok'},
          'errors': [],
        });
      });
      final result = await emptyErrors.execute(
        const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
      );
      expect(result['data'], {'me': 'ok'});
    });

    test('network failures map to NETWORK_ERROR', () async {
      for (final error in <Object>[
        const SocketException('down'),
        http.ClientException('offline'),
        TimeoutException('slow'),
      ]) {
        final transport = _graphQlTransport((_) async => throw error);
        await expectLater(
          transport.execute(
            const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
          ),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.networkError)
              .having((e) => e.message, 'message', 'Network error')
              .having((e) => e.cause, 'cause', same(error))),
          reason: 'error type ${error.runtimeType}',
        );
      }
    });

    test('pre-cancelled execution fails loud without handler call', () async {
      var calls = 0;
      final transport = TkwfMockTransport((_) async {
        calls++;
        return {'data': {}};
      });
      final token = TkwfCancelToken()..cancel();
      await expectLater(
        transport.execute(TkwfRequest(
          field: 'me',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(cancelToken: token),
        )),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      expect(calls, 0);
    });

    test('cancelled tokens fail loud without or during HTTP send', () async {
      var calls = 0;
      final transport = _graphQlTransport((_) async {
        calls++;
        return _jsonResponse({'data': {}});
      });
      final preCancelled = TkwfCancelToken()..cancel();
      await expectLater(
        transport.execute(TkwfRequest(
          field: 'me',
          kind: TkwfOperationKind.query,
          callOptions: TkwfCallOptions(cancelToken: preCancelled),
        )),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)
            .having((e) => e.message, 'message', 'Request cancelled')),
      );
      expect(calls, 0);

      final gate = Completer<http.Response>();
      final hanging = _graphQlTransport((_) => gate.future);
      final token = TkwfCancelToken();
      final future = hanging.execute(TkwfRequest(
        field: 'me',
        kind: TkwfOperationKind.query,
        callOptions: TkwfCallOptions(cancelToken: token),
      ));
      token.cancel();
      await expectLater(
        future,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      gate.complete(_jsonResponse({'data': {}}));
    });
  });

  group('GraphQLTransport retry policy', () {
    test('retries retryable query failures up to maxAttempts then succeeds',
        () async {
      var attempts = 0;
      final transport = _graphQlTransport(
        (request) async {
          attempts++;
          if (attempts < 3) {
            return _jsonResponse({'error': 'busy'}, status: 500);
          }
          return _jsonResponse({
            'data': {'me': 'ok'}
          });
        },
        retry: const TkwfRetryConfig(
          maxAttempts: 3,
          baseDelaySeconds: 0.001,
          maxDelaySeconds: 0.002,
          jitter: false,
        ),
      );
      final result = await transport.execute(
        const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
      );
      expect(attempts, 3);
      expect(result['data'], {'me': 'ok'});
    });

    test('exhausted retries rethrow the last error', () async {
      var attempts = 0;
      final transport = _graphQlTransport(
        (_) async {
          attempts++;
          return _jsonResponse({}, status: 500);
        },
        retry: const TkwfRetryConfig(
          maxAttempts: 2,
          baseDelaySeconds: 0.001,
          maxDelaySeconds: 0.001,
          jitter: false,
        ),
      );
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.serverError)),
      );
      expect(attempts, 2);
    });

    test('mutations are not retried unless retryMutations + idempotency key',
        () async {
      Future<int> runMutation({
        required TkwfRetryConfig retry,
        Map<String, dynamic>? variables,
      }) async {
        var attempts = 0;
        final transport = _graphQlTransport(
          (_) async {
            attempts++;
            return _jsonResponse({}, status: 500);
          },
          retry: retry,
        );
        await expectLater(
          transport.execute(TkwfRequest(
            field: 'doThing',
            kind: TkwfOperationKind.mutation,
            variables: variables,
          )),
          throwsA(isA<DomainClientError>()),
        );
        return attempts;
      }

      const fast = TkwfRetryConfig(
        maxAttempts: 3,
        baseDelaySeconds: 0.001,
        maxDelaySeconds: 0.001,
        jitter: false,
      );
      expect(await runMutation(retry: fast), 1);
      expect(
        await runMutation(
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0.001,
            maxDelaySeconds: 0.001,
            jitter: false,
            retryMutations: true,
          ),
          variables: {'idempotencyKey': '   '},
        ),
        1,
      );
      expect(
        await runMutation(
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0.001,
            maxDelaySeconds: 0.001,
            jitter: false,
            retryMutations: true,
          ),
          variables: {'idempotency_key': 'key-1'},
        ),
        3,
      );
    });

    test('429 is never retried even when retryOn includes RATE_LIMITED',
        () async {
      var attempts = 0;
      final transport = _graphQlTransport(
        (_) async {
          attempts++;
          return _jsonResponse({}, status: 429);
        },
        retry: const TkwfRetryConfig(
          maxAttempts: 3,
          baseDelaySeconds: 0.001,
          maxDelaySeconds: 0.001,
          jitter: false,
          retryOn: ['RATE_LIMITED'],
        ),
      );
      await expectLater(
        transport.execute(
          const TkwfRequest(field: 'me', kind: TkwfOperationKind.query),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.rateLimited)),
      );
      expect(attempts, 1);
    });

    test('cancel during backoff aborts retry with CANCELLED', () async {
      var attempts = 0;
      final transport = _graphQlTransport(
        (_) async {
          attempts++;
          return _jsonResponse({}, status: 500);
        },
        retry: const TkwfRetryConfig(
          maxAttempts: 3,
          baseDelaySeconds: 5,
          maxDelaySeconds: 10,
          jitter: false,
        ),
      );
      final token = TkwfCancelToken();
      final future = transport.execute(TkwfRequest(
        field: 'me',
        kind: TkwfOperationKind.query,
        callOptions: TkwfCallOptions(cancelToken: token),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      token.cancel();
      await expectLater(
        future,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      expect(attempts, 1);
    });

    test('static retry helpers: backoff, delay and isOperationRetryable',
        () async {
      expect(BaseHttpTransport.calculateBackoff(1, 1, 10, false), 1);
      expect(BaseHttpTransport.calculateBackoff(2, 1, 10, false), 2);
      expect(BaseHttpTransport.calculateBackoff(3, 1, 10, false), 4);
      expect(BaseHttpTransport.calculateBackoff(4, 1, 10, false), 8);
      expect(BaseHttpTransport.calculateBackoff(5, 1, 10, false), 10);
      final jittered =
          BaseHttpTransport.calculateBackoff(1, 1, 10, true, random: Random(1));
      expect(jittered, inInclusiveRange(0.5, 1.0));

      final started = DateTime.now();
      await BaseHttpTransport.delay(const Duration(milliseconds: 5), null);
      expect(DateTime.now().difference(started).inMilliseconds,
          greaterThanOrEqualTo(4));

      final preCancelled = TkwfCancelToken()..cancel();
      await expectLater(
        BaseHttpTransport.delay(const Duration(seconds: 5), preCancelled),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      final token = TkwfCancelToken();
      final delayed =
          BaseHttpTransport.delay(const Duration(seconds: 5), token);
      token.cancel();
      await expectLater(
        delayed,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );

      final queryCtx = RequestContext(
        field: 'x',
        type: TkwfOperationKind.query,
        timestamp: 't',
      );
      final mutationCtx = RequestContext(
        field: 'x',
        type: TkwfOperationKind.mutation,
        variables: {'idempotencyKey': ' k '},
        timestamp: 't',
      );
      final plainMutation = RequestContext(
        field: 'x',
        type: TkwfOperationKind.mutation,
        timestamp: 't',
      );
      final serverError = DomainClientError('x', TkwfErrorCodes.serverError);
      final rateLimited = DomainClientError('x', TkwfErrorCodes.rateLimited);
      final timedOut = DomainClientError('x', TkwfErrorCodes.timeout);
      expect(
          BaseHttpTransport.isOperationRetryable(serverError, queryCtx, false),
          isTrue);
      expect(
          BaseHttpTransport.isOperationRetryable(rateLimited, queryCtx, false),
          isFalse);
      // v4.10.172: unified exclusion set (including TIMEOUT).
      expect(BaseHttpTransport.isOperationRetryable(timedOut, queryCtx, false),
          isFalse);
      expect(
          BaseHttpTransport.isOperationRetryable(timedOut, mutationCtx, true),
          isFalse);
      // N-2: non-transient client errors never retry even when retryOn lists them.
      final invalidArgument =
          DomainClientError('x', TkwfErrorCodes.invalidArgument);
      final cancelled = DomainClientError('x', TkwfErrorCodes.cancelled);
      expect(
          BaseHttpTransport.isOperationRetryable(
              invalidArgument, queryCtx, false),
          isFalse);
      expect(
          BaseHttpTransport.isOperationRetryable(
              invalidArgument, mutationCtx, true),
          isFalse);
      expect(BaseHttpTransport.isOperationRetryable(cancelled, queryCtx, false),
          isFalse);
      expect(
          BaseHttpTransport.isOperationRetryable(
              serverError, mutationCtx, false),
          isFalse);
      expect(
          BaseHttpTransport.isOperationRetryable(
              serverError, mutationCtx, true),
          isTrue);
      expect(
          BaseHttpTransport.isOperationRetryable(
              serverError, plainMutation, true),
          isFalse);
    });
  });

  group('GraphQLTransport interceptors, tenant and events', () {
    test(
        'onRequest modifies context; signHandler merges headers; onResponse reports',
        () async {
      late http.Request captured;
      Map<String, String>? signedHeaders;
      ResponseContext? seenResponse;
      final transport = _graphQlTransport(
        (request) async {
          captured = request;
          return _jsonResponse({
            'data': {'me': 'ok'}
          });
        },
        onRequest: (ctx) async => RequestContext(
          field: 'renamed',
          type: TkwfOperationKind.mutation,
          variables: {'idempotencyKey': 'k'},
          variableTypes: {'id': 'String!'},
          timestamp: ctx.timestamp,
        ),
        signHandler: (sign) async {
          signedHeaders = Map<String, String>.from(sign.headers);
          return {'X-Sign': 'sig-1'};
        },
        onResponse: (response) => seenResponse = response,
      );
      await transport.execute(TkwfRequest(
        field: 'me',
        kind: TkwfOperationKind.query,
        variables: {'a': 1},
      ));
      expect(captured.headers['X-Sign'], 'sig-1');
      expect(signedHeaders, isNotNull);
      expect(signedHeaders!.containsKey('X-Sign'), isFalse);
      expect(seenResponse, isNotNull);
      expect(seenResponse!.data, {
        'data': {'me': 'ok'}
      });
      expect(seenResponse!.request.field, 'renamed');
      expect(seenResponse!.request.type, TkwfOperationKind.mutation);
      expect(seenResponse!.request.variables, {'idempotencyKey': 'k'});
      expect(seenResponse!.request.variableTypes, {'id': 'String!'});
      expect(seenResponse!.durationMs, greaterThanOrEqualTo(0));
      expect(seenResponse!.events, isNull);
    });

    test(
        'tenant header precedence: Zone > provider > static; explicit header wins',
        () async {
      var providerValue = 'tenant-provider';
      final headers = <Map<String, String>>[];
      final transport = _graphQlTransport(
        (request) async {
          headers.add(request.headers);
          return _jsonResponse({'data': {}});
        },
        tenantId: 'tenant-static',
        tenantIdProvider: () => providerValue,
      );

      await transport.execute(
        const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
      );
      expect(headers.last['X-Tenant-Id'], 'tenant-provider');

      await TkwfTenantScope.runWithTenant(' tenant-zone ', () {
        return transport.execute(
          const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
        );
      });
      expect(headers.last['X-Tenant-Id'], 'tenant-zone');

      await TkwfTenantScope.runWithTenant(null, () {
        return transport.execute(
          const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
        );
      });
      expect(headers.last.containsKey('X-Tenant-Id'), isFalse);

      await TkwfTenantScope.runWithTenant('   ', () {
        return transport.execute(
          const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
        );
      });
      expect(headers.last.containsKey('X-Tenant-Id'), isFalse);

      await TkwfTenantScope.runWithTenant(null, () {
        return TkwfTenantScope.runWithTenantValue(
          const TenantInherit(),
          () => transport.execute(
            const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
          ),
        );
      });
      expect(headers.last['X-Tenant-Id'], 'tenant-provider');

      await TkwfTenantScope.runWithTenantValue(
        const TenantSpecific('tenant-explicit'),
        () => transport.execute(
          const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
        ),
      );
      expect(headers.last['X-Tenant-Id'], 'tenant-explicit');

      providerValue = '   ';
      await transport.execute(
        const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
      );
      expect(headers.last.containsKey('X-Tenant-Id'), isFalse);

      providerValue = '';
      final staticTransport = _graphQlTransport(
        (request) async {
          headers.add(request.headers);
          return _jsonResponse({'data': {}});
        },
        tenantId: ' static ',
      );
      await staticTransport.execute(
        const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
      );
      expect(headers.last['X-Tenant-Id'], 'static');

      final explicitTransport = _HeaderTransport(TransportOptions(
        url: _url,
        tenantId: 'from-options',
        httpClient: MockClient((request) async {
          headers.add(request.headers);
          return _jsonResponse({'data': {}});
        }),
      ));
      await explicitTransport.sendWithHeaders({'x-tenant-id': 'explicit'});
      expect(headers.last['x-tenant-id'], 'explicit');
      expect(
        headers.last.keys.where((k) => k.toLowerCase() == 'x-tenant-id').length,
        1,
      );
    });

    test('events are extracted and handed to onResponse', () async {
      ResponseContext? seen;
      final transport = _graphQlTransport(
        (_) async {
          return _jsonResponse({
            'data': {'save': true},
            'extensions': {
              'tkwf': {
                'events': [
                  {
                    'name': 'order.created',
                    'type': 'OrderCreated',
                    'data': {'id': 1},
                    'triggeredBy': 'admin',
                    'timestamp': '2026-01-01T00:00:00Z',
                    'correlationId': 'c-1',
                  },
                  {'name': 'invalid-entry'},
                ],
              }
            },
          });
        },
        onResponse: (response) => seen = response,
      );
      await transport.execute(
        const TkwfRequest(field: 'save', kind: TkwfOperationKind.mutation),
      );
      expect(seen!.events, hasLength(1));
      final event = seen!.events!.single;
      expect(event.name, 'order.created');
      expect(event.type, 'OrderCreated');
      expect(event.data, {'id': 1});
      expect(event.triggeredBy, 'admin');
      expect(event.correlationId, 'c-1');
      expect(event.timestamp, '2026-01-01T00:00:00Z');
    });

    test('events parse failures degrade to null', () async {
      ResponseContext? seen;
      final transport = _graphQlTransport(
        (_) async {
          return _jsonResponse({
            'data': {},
            'extensions': {
              'tkwf': {
                'events': [
                  {'bad': true}
                ]
              }
            },
          });
        },
        onResponse: (response) => seen = response,
      );
      await transport.execute(
        const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
      );
      expect(seen!.events, isNull);

      final noExtensions = _graphQlTransport(
        (_) async => _jsonResponse({'data': {}}),
        onResponse: (response) => seen = response,
      );
      await noExtensions.execute(
        const TkwfRequest(field: 'x', kind: TkwfOperationKind.query),
      );
      expect(seen!.events, isNull);
    });

    test('executeRawGraphQL posts just {"query"}', () async {
      late http.Request captured;
      final transport = _graphQlTransport((request) async {
        captured = request;
        return _jsonResponse({
          'data': {'items': 1}
        });
      });
      final result = await transport.executeRawGraphQL(
        'query { items }',
        sessionKey: 'sk_raw',
      );
      expect(jsonDecode(captured.body), {'query': 'query { items }'});
      expect(captured.headers['X-Session-Key'], 'sk_raw');
      expect(result['data'], {'items': 1});
    });
  });

  group('BaseHttpTransport shared behaviors', () {
    test('injected http client is not closed by transport.close()', () async {
      final tracking = _TrackingClient(MockClient((_) async {
        return _jsonResponse({'data': {}});
      }));
      final transport = _graphQlTransport(
        (_) async => _jsonResponse({'data': {}}),
        httpClient: tracking,
      );
      await transport.close();
      await transport.close();
      expect(tracking.closeCount, 0);
    });

    test('parseErrorMeta and errorWithMeta construct envelopes', () {
      expect(BaseHttpTransport.parseErrorMeta('').details, isNull);
      expect(BaseHttpTransport.parseErrorMeta('not-json').details, isNull);
      expect(BaseHttpTransport.parseErrorMeta('[]').details, isNull);
      final meta = BaseHttpTransport.parseErrorMeta(
        '{"translationKey":"Errors.X","messageArgs":["a"],"traceId":"t","other":1}',
      );
      expect(meta.translationKey, 'Errors.X');
      expect(meta.messageArgs, ['a']);
      expect(meta.traceId, 't');
      expect((meta.details as Map)['other'], 1);

      final err = BaseHttpTransport.errorWithMeta(
        'msg',
        TkwfErrorCodes.conflict,
        409,
        meta: meta,
        retryAfterSeconds: 2,
      );
      expect(err.message, 'msg');
      expect(err.code, TkwfErrorCodes.conflict);
      expect(err.httpStatus, 409);
      expect(err.retryAfterSeconds, 2);
      expect(err.translationKey, 'Errors.X');
      expect(err.messageArgs, ['a']);
      expect(err.traceId, 't');
      expect(err.details, meta.details);
    });
  });
}
