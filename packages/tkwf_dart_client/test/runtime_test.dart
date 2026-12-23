import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

class _PlainTransport extends TkwfTransport {
  _PlainTransport(this.handler);

  final Future<Map<String, dynamic>> Function(TkwfRequest request) handler;
  final List<TkwfRequest> requests = [];

  @override
  Future<Map<String, dynamic>> execute(TkwfRequest request) {
    requests.add(request);
    return handler(request);
  }
}

class _EchoService extends TkwfService {
  _EchoService(super.context);

  Future<String> echo({TkwfCallOptions? options}) {
    return callOperation<String>(
      const TkwfOperation(
        field: 'echo',
        kind: TkwfOperationKind.query,
        selection: 'value',
        variableTypes: {'text': 'String!'},
      ),
      variables: {'text': 'hi'},
      decode: (data) {
        final map = tkwfDecodeMap(data, 'echo');
        return tkwfDecodeString(map['value'], 'echo.value');
      },
      options: options,
    );
  }
}

class _EchoQueryBuilder extends QueryBuilderBase<String> {
  _EchoQueryBuilder(super.context)
      : super(
          resolverField: 'echoes',
          defaultFields: const ['value'],
          decodeEntity: (node) => tkwfDecodeString(node, 'echo'),
        );

  @override
  QueryBuilderBase<String> newInstance() => _EchoQueryBuilder(context);
}

void main() {
  group('TkwfRestTransport runtime (v4.10.188 C-1)', () {
    test(
        'fails loud on missing metadata without issuing HTTP + rejects non-object response',
        () async {
      var httpCalls = 0;
      final transport = TkwfRestTransport(TkwfRestTransportOptions(
        url: 'https://example.test',
        httpClient: MockClient((_) async {
          httpCalls++;
          return http.Response('{}', 200);
        }),
      ));
      await expectLater(
        transport.execute(const TkwfRequest(
          field: 'listUsers',
          kind: TkwfOperationKind.query,
        )),
        throwsA(
          isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message',
                  contains('has no rest metadata')),
        ),
      );
      expect(httpCalls, 0);
      expect(
        () => transport.parseResponse(<dynamic>[], 200),
        throwsA(
          isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.httpStatus, 'httpStatus', 200),
        ),
      );
    });

    test('host with transportType.rest decodes flat REST response via marker',
        () async {
      var httpCalls = 0;
      final host = TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(
          services: {_EchoService: (ctx) => _EchoService(ctx)},
          queryBuilders: {},
        ),
        options: TkwfOptions(
          endpoint: 'https://example.test',
          transportType: TkwfTransportType.rest,
          storage: InMemoryStorage(),
          restPrefixDiagnostics: 'off',
          httpClient: MockClient((request) async {
            httpCalls++;
            expect(request.method, 'GET');
            expect(request.url.path, '/api/echo');
            expect(request.url.queryParameters['text'], 'hi');
            return http.Response('{"value":"hi"}', 200,
                headers: {'content-type': 'application/json'});
          }),
          restOperations: const {
            'echo': TkwfRestOperationMeta(
              method: 'GET',
              route: '/echo',
              moduleKey: '',
              moduleDefaultPrefix: '',
              bindings: [
                TkwfRestBinding(
                  name: 'text',
                  source: 'Query',
                  wireName: 'text',
                  isBodyWrapper: false,
                ),
              ],
            ),
          },
        ),
      );
      await host.bootstrap();
      final service = host.guest.use<_EchoService>();
      expect(await service.echo(), 'hi');
      expect(httpCalls, 1);
      await host.dispose();
    });

    test('REST endpoint with path fails fast at construction', () {
      expect(
        () => TkwfRestTransport(
            TkwfRestTransportOptions(url: 'https://example.test/graphql')),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('host root URL'))),
      );
    });
  });

  group('TkwfMockTransport', () {
    test('raw execution passes field raw and query variables', () async {
      final seen = <TkwfRequest>[];
      final transport = MockTransport((request) async {
        seen.add(request);
        return {
          'data': {
            'items': [
              {'id': 1}
            ]
          }
        };
      });
      final result = await transport.executeRawGraphQL(
        'query { items }',
        sessionKey: 'sk',
        bearerToken: 'jwt',
      );
      expect(result['data'], {
        'items': [
          {'id': 1}
        ]
      });
      final req = seen.single;
      expect(req.field, 'raw');
      expect(req.kind, TkwfOperationKind.query);
      expect(req.variables, {'query': 'query { items }'});
      expect(req.sessionKey, 'sk');
      expect(req.bearerToken, 'jwt');
    });

    test('pre-cancelled raw execution fails loud without handler call',
        () async {
      var calls = 0;
      final transport = TkwfMockTransport((_) async {
        calls++;
        return {'data': {}};
      });
      final token = TkwfCancelToken()..cancel();
      await expectLater(
        transport.executeRawGraphQL(
          'query { x }',
          options: TkwfCallOptions(cancelToken: token),
        ),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      expect(calls, 0);
    });

    test('tkwfMockError throws a DomainClientError', () {
      expect(
        () =>
            tkwfMockError('denied', TkwfErrorCodes.forbidden, httpStatus: 403),
        throwsA(
          isA<DomainClientError>()
              .having((e) => e.message, 'message', 'denied')
              .having((e) => e.code, 'code', TkwfErrorCodes.forbidden)
              .having((e) => e.httpStatus, 'httpStatus', 403),
        ),
      );
    });
  });

  group('events', () {
    test('parseRpcEventEnvelope tolerates malformed payloads', () {
      expect(parseRpcEventEnvelope(null), isEmpty);
      expect(parseRpcEventEnvelope('not-json'), isEmpty);
      expect(parseRpcEventEnvelope('[]'), isEmpty);
      expect(parseRpcEventEnvelope(<String, dynamic>{}), isEmpty);
      expect(parseRpcEventEnvelope({'events': 'nope'}), isEmpty);
      final parsed = parseRpcEventEnvelope(jsonEncode({
        'events': [
          {'name': 'a', 'type': 'A', 'timestamp': 't1'},
          {
            'name': 'b',
            'type': 'B',
            'data': {'x': 1},
            'timestamp': 't2',
            'triggeredBy': 'user',
            'correlationId': 'c'
          },
          {'name': 'bad'},
          'not-map',
          {'name': 1, 'type': 'C', 'timestamp': 't3'},
          {
            'name': 'c',
            'type': 'C',
            'data': {'y': 2},
            'timestamp': 't4',
            'triggeredBy': 7,
            'correlationId': false
          },
        ]
      }));
      expect(parsed, hasLength(3));
      expect(parsed[0].name, 'a');
      expect(parsed[0].data, <String, dynamic>{});
      expect(parsed[0].triggeredBy, isNull);
      expect(parsed[0].correlationId, isNull);
      expect(parsed[1].data, {'x': 1});
      expect(parsed[1].triggeredBy, 'user');
      expect(parsed[1].correlationId, 'c');
      expect(parsed[2].data, {'y': 2});
      expect(parsed[2].triggeredBy, isNull);
      expect(parsed[2].correlationId, isNull);

      expect(
        parsed[0].toJson(),
        {
          'name': 'a',
          'type': 'A',
          'data': <String, dynamic>{},
          'timestamp': 't1'
        },
      );
      expect(parsed[1].toJson(), {
        'name': 'b',
        'type': 'B',
        'data': {'x': 1},
        'triggeredBy': 'user',
        'timestamp': 't2',
        'correlationId': 'c',
      });
    });

    test('base64UrlDecode decodes unpadded UTF-8 JSON and rejects garbage', () {
      const source = '{"name":"订单","ok":true}';
      final encoded = base64Url.encode(utf8.encode(source)).replaceAll('=', '');
      expect(base64UrlDecode(encoded), source);
      expect(() => base64UrlDecode('***'), throwsA(isA<FormatException>()));
    });

    test('TkwfEventBus dispatches by name and isolates failures', () {
      final bus = TkwfEventBus();
      expect(bus.isEmpty, isTrue);
      final receivedA = <String>[];
      final receivedB = <String>[];
      final off = bus.on('a', (event) {
        receivedA.add(event.data.toString());
        throw StateError('handler failure');
      });
      bus.on('a', (event) => receivedA.add('second:${event.data}'));
      bus.on('b', (event) => receivedB.add(event.name));
      expect(bus.isEmpty, isFalse);

      bus.emit(
          const RpcEventData(name: '', type: 'X', data: null, timestamp: 't'));
      bus.emit(
          const RpcEventData(name: 'a', type: 'X', data: 1, timestamp: 't'));
      expect(receivedA, ['1', 'second:1']);
      expect(receivedB, isEmpty);

      bus.dispatch(const [
        RpcEventData(name: 'b', type: 'Y', data: null, timestamp: 't'),
        RpcEventData(name: 'a', type: 'X', data: 2, timestamp: 't'),
      ]);
      expect(receivedB, ['b']);
      expect(receivedA, ['1', 'second:1', '2', 'second:2']);

      off();
      bus.emit(
          const RpcEventData(name: 'a', type: 'X', data: 3, timestamp: 't'));
      expect(receivedA.last, 'second:3');
      bus.off('missing', (_) {});
      bus.clear();
      expect(bus.isEmpty, isTrue);
    });
  });

  group('TkwfCancelToken', () {
    test('cancel is idempotent and throwIfCancelled/guard fail with CANCELLED',
        () async {
      final token = TkwfCancelToken();
      expect(token.isCancelled, isFalse);
      token.throwIfCancelled();
      token.cancel();
      token.cancel();
      expect(token.isCancelled, isTrue);
      await token.whenCancelled;
      expect(
        token.throwIfCancelled,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)
            .having((e) => e.message, 'message', 'Request cancelled')),
      );
      await expectLater(
        token.guard(Future<String>.value('late')),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );

      final ok = TkwfCancelToken();
      expect(await ok.guard(Future<int>.value(5)), 5);

      final racing = TkwfCancelToken();
      final pending = Completer<String>();
      final guarded = racing.guard(pending.future);
      racing.cancel();
      await expectLater(
        guarded,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.cancelled)),
      );
      pending.complete('ignored');
    });
  });

  group('decode helpers', () {
    test('successful decoding', () {
      expect(tkwfDecodeMap({'a': 1}, 'p'), {'a': 1});
      expect(tkwfDecodeList([1, 'x'], 'p'), [1, 'x']);
      expect(
        tkwfDecodeListOf<int>([1, 2.0], 'p', tkwfDecodeInt),
        [1, 2],
      );
      expect(tkwfDecodeString('s', 'p'), 's');
      expect(tkwfDecodeInt(4, 'p'), 4);
      expect(tkwfDecodeInt(4.0, 'p'), 4);
      expect(tkwfDecodeDouble(1, 'p'), 1.0);
      expect(tkwfDecodeDouble('2.5', 'p'), 2.5);
      expect(
          tkwfDecodeDecimal('12345678901234.5678', 'p'), '12345678901234.5678');
      expect(tkwfDecodeDecimal('-1.5e+3', 'p'), '-1.5e+3');
      expect(tkwfDecodeBool(true, 'p'), isTrue);
      final date = DateTime.utc(2026, 5, 6);
      expect(tkwfDecodeDateTime(date, 'p'), date);
      expect(
        tkwfDecodeDateTime('2026-05-06T00:00:00.000Z', 'p'),
        date,
      );
      expect(tkwfDecodeNullable<int>(null, 'p', tkwfDecodeInt), isNull);
      expect(tkwfDecodeNullable<int>(2, 'p', tkwfDecodeInt), 2);
      expect(
        tkwfEncodeDateTime(DateTime.parse('2026-05-06T08:00:00+08:00')),
        '2026-05-06T00:00:00.000Z',
      );
      expect(tkwfJsonEncode({'a': 1}), '{"a":1}');
    });

    test('shape mismatches report the field path', () {
      Matcher formatError(String path) => throwsA(
            isA<FormatException>().having(
              (e) => e.message,
              'message',
              contains(path),
            ),
          );
      expect(() => tkwfDecodeMap([], 'node'), formatError('node'));
      expect(() => tkwfDecodeList('x', 'items'), formatError('items'));
      expect(
        () => tkwfDecodeListOf<int>(['x'], 'items', tkwfDecodeInt),
        formatError('items[0]'),
      );
      expect(() => tkwfDecodeString(1, 'name'), formatError('name'));
      expect(() => tkwfDecodeInt(1.5, 'count'), formatError('count'));
      expect(() => tkwfDecodeInt(double.nan, 'count'), formatError('count'));
      expect(() => tkwfDecodeDouble('abc', 'amount'), formatError('amount'));
      expect(() => tkwfDecodeDouble(true, 'amount'), formatError('amount'));
      // v4.10.180: decimal wire is strict string; JSON numbers/loose text reject.
      for (final bad in <Object?>[12.5, 12, '.5', '12.', '1.2abc', '']) {
        expect(() => tkwfDecodeDecimal(bad, 'amount'), formatError('amount'));
      }
      expect(() => tkwfDecodeBool('true', 'flag'), formatError('flag'));
      expect(() => tkwfDecodeDateTime('not-a-date', 'at'), formatError('at'));
    });
  });

  group('session, storage and payloads', () {
    test('TkwfSession round-trips sessionKey and external sessions', () {
      const sk = TkwfSession(
        sessionKey: 'sk_1',
        userName: 'admin',
        displayName: 'Admin',
      );
      expect(sk.isAuthenticated, isTrue);
      expect(sk.isExternalJwt, isFalse);
      final skJson = sk.toJson();
      expect(skJson['sessionKey'], 'sk_1');
      expect(skJson['externalSession'], isNull);
      final restored = TkwfSession.fromJsonString(jsonEncode(skJson))!;
      expect(restored.sessionKey, 'sk_1');
      expect(restored.userName, 'admin');
      expect(restored.displayName, 'Admin');

      const ext = TkwfSession(
        externalSession: ExternalSession(
          accessToken: 'jwt',
          refreshToken: 'refresh',
          expiresAt: 1234,
        ),
      );
      expect(ext.isAuthenticated, isTrue);
      expect(ext.isExternalJwt, isTrue);
      final extJson = ext.toJson();
      expect(extJson['sessionKey'], isNull);
      expect(extJson['userName'], isNull);
      expect(extJson['displayName'], isNull);
      final restoredExt = TkwfSession.fromJsonString(jsonEncode(extJson))!;
      expect(restoredExt.externalSession!.accessToken, 'jwt');
      expect(restoredExt.externalSession!.refreshToken, 'refresh');
      expect(restoredExt.externalSession!.expiresAt, 1234);
    });

    test('TkwfSession malformed payloads and mutual exclusion', () {
      expect(
        () => TkwfSession.fromJsonString('not-json'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => TkwfSession.fromJsonString('[]'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => TkwfSession.fromJsonString(jsonEncode({
          'sessionKey': 'sk',
          'externalSession': {'accessToken': 'jwt'},
        })),
        throwsA(isA<FormatException>()),
      );
      expect(TkwfSession.fromJsonString('{}'), isNull);
      expect(
          TkwfSession.fromJsonString(jsonEncode({'sessionKey': ''})), isNull);
      expect(
        TkwfSession.fromJsonString(jsonEncode({
          'externalSession': {'accessToken': '', 'refreshToken': 'r'}
        })),
        isNull,
      );
      expect(
        () => TkwfSession(
          sessionKey: 'sk',
          externalSession: const ExternalSession(
            accessToken: 'jwt',
            refreshToken: 'r',
          ),
        ),
        throwsA(isA<AssertionError>()),
      );
      expect(
        ExternalSession.fromJson(null),
        isNull,
      );
      expect(
        ExternalSession.fromJson({'accessToken': 1}),
        isNull,
      );
      expect(
        ExternalSession.fromJson({'accessToken': 'jwt'})!.refreshToken,
        '',
      );
    });

    test('TkwfSession.copyWith clears sessionKey/external flags', () {
      const sk = TkwfSession(sessionKey: 'sk', userName: 'u', displayName: 'd');
      final cloned = sk.copyWith(displayName: 'new');
      expect(cloned.sessionKey, 'sk');
      expect(cloned.userName, 'u');
      expect(cloned.displayName, 'new');
      final cleared = sk.copyWith(clearSessionKey: true);
      expect(cleared.sessionKey, isNull);
      expect(cleared.isAuthenticated, isFalse);

      const ext = TkwfSession(
        externalSession: ExternalSession(accessToken: 'jwt', refreshToken: 'r'),
      );
      final clearedExt = ext.copyWith(clearExternal: true);
      expect(clearedExt.externalSession, isNull);
      expect(clearedExt.isAuthenticated, isFalse);
    });

    test('InMemoryStorage tracks counters and seeds values', () async {
      final storage = InMemoryStorage(seed: {'k': 'v'});
      expect(await storage.read('k'), 'v');
      expect(storage.readCount, 1);
      await storage.write('k2', 'v2');
      expect(storage.writeCount, 1);
      expect(storage.peek('k2'), 'v2');
      await storage.delete('k');
      expect(storage.deleteCount, 1);
      expect(await storage.read('k'), isNull);
      expect(storage.peek('missing'), isNull);
    });

    test('runtime payload fromJson parses full and tolerant payloads', () {
      final login = TkwfLoginPayload.fromJson({
        'success': true,
        'userName': 'u',
        'displayName': 'd',
        'sessionKey': 'sk',
        'accessToken': 'at',
        'refreshToken': 'rt',
        'expiresAt': '2099-01-01T00:00:00Z',
        'deviceId': 'dev',
        'extensions': {'k': 1},
      });
      expect(login.success, isTrue);
      expect(login.userName, 'u');
      expect(login.displayName, 'd');
      expect(login.sessionKey, 'sk');
      expect(login.accessToken, 'at');
      expect(login.refreshToken, 'rt');
      expect(login.expiresAt, '2099-01-01T00:00:00Z');
      expect(login.deviceId, 'dev');
      expect(login.extensions, {'k': 1});
      final emptyLogin = TkwfLoginPayload.fromJson({'success': 'true'});
      expect(emptyLogin.success, isFalse);
      expect(emptyLogin.sessionKey, isNull);

      final challenge = TkwfChallengeResponse.fromJson({
        'challengeToken': 'ct',
        'salt': 's',
        'iterations': 1000.0,
      });
      expect(challenge.challengeToken, 'ct');
      expect(challenge.salt, 's');
      expect(challenge.iterations, 1000);
      final emptyChallenge = <String, dynamic>{};
      expect(
        () => TkwfChallengeResponse.fromJson(emptyChallenge),
        throwsFormatException,
      );
      expect(
        () => TkwfChallengeResponse.fromJson({
          'challengeToken': 'ct',
          'salt': '',
          'iterations': 1000,
        }),
        throwsFormatException,
      );
      for (final badIters in <Object?>[0, -1, 1.5, '1000', null]) {
        expect(
          () => TkwfChallengeResponse.fromJson({
            'challengeToken': 'ct',
            'salt': 's',
            'iterations': badIters,
          }),
          throwsFormatException,
          reason: 'iterations=$badIters',
        );
      }

      final register =
          TkwfRegisterResult.fromJson({'success': true, 'message': 'ok'});
      expect(register.success, isTrue);
      expect(register.message, 'ok');
      expect(TkwfRegisterResult.fromJson({}).success, isFalse);

      final ping = TkwfPingResult.fromJson({
        'success': true,
        'isAuthenticated': true,
        'userName': 'u',
        'sessionKey': 'sk',
      });
      expect(ping.success, isTrue);
      expect(ping.isAuthenticated, isTrue);
      expect(ping.userName, 'u');
      expect(ping.sessionKey, 'sk');
      final emptyPing = TkwfPingResult.fromJson({});
      expect(emptyPing.success, isFalse);
      expect(emptyPing.isAuthenticated, isFalse);
    });
  });

  group('contracts, service facade and context', () {
    test('TkwfService.callOperation forwards request and decodes data',
        () async {
      final transport = _PlainTransport((request) async => {
            'data': {
              'echo': {'value': 'echo:${request.variables!['text']}'}
            }
          });
      final delegate = _RecordingDelegate(transport)
        ..sessionKey = 'sk_1'
        ..bearerToken = 'jwt_1';
      final service = _EchoService(TkwfContext(delegate));
      final cancel = TkwfCancelToken();
      final options = TkwfCallOptions(
        cancelToken: cancel,
        timeoutMs: 1500,
        idempotencyKey: 'echo-key',
      );
      expect(await service.echo(options: options), 'echo:hi');
      final req = transport.requests.single;
      expect(req.field, 'echo');
      expect(req.kind, TkwfOperationKind.query);
      expect(req.variables, {'text': 'hi'});
      expect(req.variableTypes, {'text': 'String!'});
      expect(req.selection, 'value');
      expect(req.callOptions, same(options));
      expect(req.callOptions?.cancelToken, same(cancel));
      expect(req.sessionKey, 'sk_1');
      expect(req.bearerToken, 'jwt_1');
    });

    test(
        'callOperation wraps FormatException as INVALID_ARGUMENT and rejects malformed bodies',
        () async {
      final badData = _PlainTransport((_) async => {
            'data': {'echo': 'not-a-map'}
          });
      final service1 = _EchoService(TkwfContext(_RecordingDelegate(badData)));
      await expectLater(
        service1.echo(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                startsWith('Invalid "echo" response: echo: expected object'))
            .having((e) => e.cause, 'cause', isA<FormatException>())),
      );

      final missingField = _PlainTransport((_) async => {'data': {}});
      final service2 =
          _EchoService(TkwfContext(_RecordingDelegate(missingField)));
      await expectLater(
        service2.echo(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having(
                (e) => e.message, 'message', contains('missing field "echo"'))),
      );

      final missingData = _PlainTransport((_) async => {});
      final service3 =
          _EchoService(TkwfContext(_RecordingDelegate(missingData)));
      await expectLater(
        service3.echo(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('missing "data"'))),
      );

      final failing = DomainClientError('down', TkwfErrorCodes.serverError);
      final transportError = _PlainTransport((_) async => throw failing);
      final delegate = _RecordingDelegate(transportError);
      final service4 = _EchoService(TkwfContext(delegate));
      await expectLater(service4.echo(), throwsA(same(failing)));
      expect(delegate.dispatched, [same(failing)]);

      final plainError = StateError('plain');
      final nonDomain = _PlainTransport((_) async => throw plainError);
      final delegate2 = _RecordingDelegate(nonDomain);
      final service5 = _EchoService(TkwfContext(delegate2));
      await expectLater(service5.echo(), throwsA(same(plainError)));
      expect(delegate2.dispatched.single, same(plainError));
    });

    test('TkwfContracts resolves entries and fails loud on unknown', () {
      final transport = _PlainTransport((_) async => {
            'data': {
              'echo': {'value': 'ok'}
            }
          });
      final context = TkwfContext(_RecordingDelegate(transport));
      final contracts = TkwfContracts(
        services: {_EchoService: (ctx) => _EchoService(ctx)},
        queryBuilders: {String: (ctx) => _EchoQueryBuilder(ctx)},
        clientErrorCodes: const ['NETWORK_ERROR'],
      );
      expect(contracts.clientErrorCodes, ['NETWORK_ERROR']);
      expect(() => contracts.clientErrorCodes.add('X'), throwsUnsupportedError);
      expect(() => contracts.services[Object] = (ctx) => _EchoService(ctx),
          throwsUnsupportedError);
      expect(
          contracts.createService(_EchoService, context), isA<_EchoService>());
      expect(contracts.createQueryBuilder<String>(context),
          isA<_EchoQueryBuilder>());
      expect(
        () => contracts.createService(_PlainTransport, context),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('not registered'))),
      );
      expect(
        () => contracts.createQueryBuilder<Object>(context),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message', contains('not registered'))),
      );
    });

    test('TkwfContext.executeRequest injects current auth and routes errors',
        () async {
      final transport = _PlainTransport((_) async => {
            'data': {'ok': true}
          });
      final delegate = _RecordingDelegate(transport)
        ..sessionKey = 'sk_live'
        ..bearerToken = 'jwt_live';
      final context = TkwfContext(delegate);
      await context.executeRequest(const TkwfRequest(
        field: 'ping',
        kind: TkwfOperationKind.mutation,
      ));
      expect(transport.requests.single.sessionKey, 'sk_live');
      expect(transport.requests.single.bearerToken, 'jwt_live');

      await context.executeRequest(const TkwfRequest(
        field: 'ping',
        kind: TkwfOperationKind.mutation,
        sessionKey: 'explicit-sk',
        bearerToken: 'explicit-jwt',
      ));
      expect(transport.requests.last.sessionKey, 'explicit-sk');
      expect(transport.requests.last.bearerToken, 'explicit-jwt');

      final error = DomainClientError('nope', TkwfErrorCodes.notFound);
      delegate.transport = _PlainTransport((_) async => throw error);
      await expectLater(
        context.executeRequest(const TkwfRequest(
          field: 'ping',
          kind: TkwfOperationKind.query,
        )),
        throwsA(same(error)),
      );
      expect(delegate.dispatched, [same(error)]);
    });

    test('service decode failures wrap and dispatch exactly once (m-2)',
        () async {
      final badValue = _RecordingDelegate(_PlainTransport((_) async => {
            'data': {
              'echo': {'value': 7}
            }
          }));
      await expectLater(
        _EchoService(TkwfContext(badValue)).echo(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('Invalid "echo" response'))
            .having((e) => e.cause, 'cause', isA<FormatException>())),
      );
      expect(badValue.dispatched, hasLength(1));
      expect(badValue.dispatched.single, isA<DomainClientError>());

      final missing = _RecordingDelegate(
          _PlainTransport((_) async => {'data': <String, dynamic>{}}));
      await expectLater(
        _EchoService(TkwfContext(missing)).echo(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having(
                (e) => e.message, 'message', contains('missing field "echo"'))),
      );
      expect(missing.dispatched, hasLength(1));
    });
  });

  group('DomainClientUser generic surface', () {
    TkwfHost buildHost(_PlainTransport transport,
        {Map<Type, TkwfQueryBuilderFactory>? queryBuilders}) {
      return TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(
          services: {_EchoService: (ctx) => _EchoService(ctx)},
          queryBuilders:
              queryBuilders ?? {String: (ctx) => _EchoQueryBuilder(ctx)},
        ),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: transport,
        ),
      );
    }

    test('use<T>/query<T> create bound facades and builders', () async {
      final requests = <TkwfRequest>[];
      final transport = TkwfMockTransport((request) async {
        requests.add(request);
        if (request.field == 'raw') {
          return {
            'data': {
              'echoes': {
                'nodes': ['a', 'b'],
                'totalCount': 2,
              }
            }
          };
        }
        return {
          'data': {
            'echo': {'value': 'ok'}
          }
        };
      });
      final host = TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(
          services: {_EchoService: (ctx) => _EchoService(ctx)},
          queryBuilders: {String: (ctx) => _EchoQueryBuilder(ctx)},
        ),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: transport,
        ),
      );
      await host.bootstrap();
      final echoed = host.guest.use<_EchoService>();
      expect(await echoed.echo(), 'ok');
      final builder = host.guest.query<String>();
      expect(await builder.executeList(), ['a', 'b']);
      final rawQuery = requests.last.variables!['query'];
      expect(rawQuery, contains('echoes(first: 100)'));
      await host.dispose();
    });

    test('query<T> requires a raw GraphQL capable transport', () async {
      final host = TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(
          services: {},
          queryBuilders: {String: (ctx) => _EchoQueryBuilder(ctx)},
        ),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: TkwfRestTransport(
            TkwfRestTransportOptions(url: 'https://example.test'),
          ),
        ),
      );
      await host.bootstrap();
      expect(
        () => host.guest.query<String>(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('does not support executeRawGraphQL'))),
      );
      await host.dispose();
    });

    test('queryRaw/mutate decode custom values and dispatch transport errors',
        () async {
      final transport = _PlainTransport((request) async {
        if (request.field == 'boom') {
          throw DomainClientError('failed', TkwfErrorCodes.serverError);
        }
        return {
          'data': {
            request.field: {'value': request.kind.name}
          }
        };
      });
      final host = buildHost(transport);
      final globalErrors = <DomainClientError>[];
      host.guest.onGlobalError(globalErrors.add);
      await host.bootstrap();
      final guest = host.guest;
      final queried = await guest.queryRaw<String>(
        'queryThing',
        variables: {'id': 1},
        variableTypes: {'id': 'Int!'},
        selection: 'value',
        decode: (data) =>
            (tkwfDecodeMap(data, 'queryThing')['value'] as String),
      );
      expect(queried, 'query');
      final req = transport.requests.last;
      expect(req.kind, TkwfOperationKind.query);
      expect(req.variables, {'id': 1});
      expect(req.variableTypes, {'id': 'Int!'});
      expect(req.selection, 'value');

      final mutated = await guest.mutate<String>(
        'mutateThing',
        decode: (data) =>
            (tkwfDecodeMap(data, 'mutateThing')['value'] as String),
      );
      expect(mutated, 'mutation');
      expect(transport.requests.last.kind, TkwfOperationKind.mutation);

      expect(await guest.queryRaw<Object?>('plain'), {'value': 'query'});

      await expectLater(
        guest.queryRaw<Object?>('boom'),
        throwsA(isA<DomainClientError>()),
      );
      expect(globalErrors.single.code, TkwfErrorCodes.serverError);

      void handler(DomainClientError e) {}
      guest.onGlobalError(handler);
      guest.offGlobalError(handler);
      await host.dispose();
    });

    test(
        'v4.10.185 C-33: queryRaw/mutate/ping accept TkwfCallOptions and forward it',
        () async {
      final transport = _PlainTransport((request) async {
        if (request.field == 'ping') {
          return {
            'data': {
              'ping': {
                'success': true,
                'isAuthenticated': true,
                'userName': 'u',
                'sessionKey': 'sk',
              }
            }
          };
        }
        return {
          'data': {
            request.field: {'value': request.kind.name}
          }
        };
      });
      final host = buildHost(transport);
      await host.bootstrap();
      final guest = host.guest;
      final token = TkwfCancelToken();
      final options = TkwfCallOptions(
        cancelToken: token,
        timeoutMs: 1234,
        tenantId: const TenantSpecific('call-tenant'),
        idempotencyKey: 'raw-key',
      );

      await guest.queryRaw<Object?>('q', options: options);
      expect(transport.requests.last.callOptions, same(options));
      await guest.mutate<Object?>('m', options: options);
      expect(transport.requests.last.callOptions, same(options));
      final ping = await guest.ping(options: options);
      expect(ping?.success, isTrue);
      expect(transport.requests.last.callOptions, same(options));

      final logoutTransport = _PlainTransport((request) async {
        if (request.field == 'loginByPassword') {
          return {
            'data': {
              'loginByPassword': {
                'success': true,
                'userName': 'u',
                'sessionKey': 'sk',
              }
            }
          };
        }
        return {
          'data': {
            'logout': {'success': true}
          }
        };
      });
      final logoutHost = TkwfHost.init(
        storageKey: 'session-logout-options',
        contracts: TkwfContracts(services: const {}, queryBuilders: const {}),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: logoutTransport,
          useSecureLogin: false,
        ),
      );
      await logoutHost.bootstrap();
      await logoutHost.guest.loginAs(userName: 'u', password: 'p');
      final logoutOptions = TkwfCallOptions(
        timeoutMs: 900,
        idempotencyKey: 'logout-key',
      );
      await logoutHost.guest.logout(options: logoutOptions);
      final logoutRequest = logoutTransport.requests.last;
      expect(logoutRequest.field, 'logout');
      expect(logoutRequest.callOptions, same(logoutOptions));
      await logoutHost.dispose();
      await host.dispose();
    });

    test(
        'queryRaw/mutate reject untyped null/object variables and dispatch INVALID_ARGUMENT',
        () async {
      final transport = _PlainTransport((request) async => {
            'data': {
              request.field: {'value': request.kind.name}
            }
          });
      final host = buildHost(transport);
      final globalErrors = <DomainClientError>[];
      host.guest.onGlobalError(globalErrors.add);
      await host.bootstrap();
      final guest = host.guest;

      final invalidCases = <(Future<Object?> Function(), String)>[
        (
          () => guest.queryRaw<Object?>('q', variables: {'x': null}),
          '变量 "x"',
        ),
        (
          () => guest.mutate<Object?>('q', variables: {
                'input': {'a': 1}
              }),
          '变量 "input"',
        ),
        (
          () => guest.queryRaw<Object?>('q', variables: {
                'ids': [1, null]
              }),
          '变量 "ids"',
        ),
      ];
      for (final entry in invalidCases) {
        await expectLater(
          entry.$1(),
          throwsA(isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
              .having((e) => e.message, 'message', contains(entry.$2))
              .having((e) => e.message, 'message', contains('variableTypes'))),
        );
      }
      expect(globalErrors, hasLength(3));
      expect(
        globalErrors.every((e) => e.code == TkwfErrorCodes.invalidArgument),
        isTrue,
      );
      expect(transport.requests, isEmpty);

      // Explicit variableTypes make object/list-of-scalar variables accepted.
      final ok = await guest.mutate<String>(
        'q',
        variables: {
          'input': {'a': 1}
        },
        variableTypes: const {'input': 'QInput!'},
        decode: (data) => (tkwfDecodeMap(data, 'q')['value'] as String),
      );
      expect(ok, 'mutation');
      expect(transport.requests.single.variableTypes, {'input': 'QInput!'});
      await host.dispose();
    });

    test('loginSecure malformed challenge and crypto failures dispatch once',
        () async {
      final requests = <TkwfRequest>[];
      final transport = TkwfMockTransport((request) async {
        requests.add(request);
        return {
          'data': {
            'requestChallenge': {
              'challengeToken': '',
              'salt': 's',
              'iterations': 1000,
            }
          }
        };
      });
      final host = TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(services: {}, queryBuilders: const {}),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: transport,
        ),
      );
      await host.bootstrap();
      final globalErrors = <DomainClientError>[];
      host.guest.onGlobalError(globalErrors.add);
      await expectLater(
        host.guest.loginSecure('user', 'pass'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('Invalid "requestChallenge" response'))),
      );
      expect(requests, hasLength(1));
      expect(globalErrors, hasLength(1));
      expect(globalErrors.single.code, TkwfErrorCodes.invalidArgument);
      await host.dispose();

      final validRequests = <TkwfRequest>[];
      final validTransport = TkwfMockTransport((request) async {
        validRequests.add(request);
        return {
          'data': {
            'requestChallenge': {
              'challengeToken': 'ct',
              'salt': 'aa',
              'iterations': 1000,
            }
          }
        };
      });
      final cryptoHost = TkwfHost.init(
        storageKey: 'session',
        contracts: TkwfContracts(services: {}, queryBuilders: const {}),
        options: TkwfOptions(
          storage: InMemoryStorage(),
          transport: validTransport,
        ),
      );
      await cryptoHost.bootstrap();
      final cryptoErrors = <DomainClientError>[];
      cryptoHost.guest.onGlobalError(cryptoErrors.add);
      await expectLater(
        cryptoHost.guest.loginSecure('user', 'pass', crypto: _ThrowingCrypto()),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having((e) => e.message, 'message',
                contains('Secure auth computation failed for "loginSecure"'))),
      );
      await expectLater(
        cryptoHost.guest
            .registerSecure('user', 'pass', crypto: _ThrowingCrypto()),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)
            .having(
                (e) => e.message,
                'message',
                contains(
                    'Secure auth computation failed for "registerSecure"'))),
      );
      // Only the requestChallenge call went out; crypto failures never reach
      // loginByContext / registerSecure HTTP.
      expect(validRequests, hasLength(1));
      expect(cryptoErrors, hasLength(2));
      expect(
        cryptoErrors.every((e) => e.code == TkwfErrorCodes.invalidArgument),
        isTrue,
      );
      await cryptoHost.dispose();
    });
  });
}

class _ThrowingCrypto implements TkwfCryptoApi {
  @override
  Future<List<int>> pbkdf2(
    String password,
    String saltHex,
    int iterations,
  ) async {
    throw ArgumentError.value(iterations, 'iterations', 'must be >= 1');
  }

  @override
  Future<String> hmac(List<int> keyBytes, String tokenBase64) async =>
      throw UnimplementedError();

  @override
  String randomSalt() => 'aa';

  @override
  String randomCodeVerifier() => 'verifier';

  @override
  String bytesToHex(List<int> bytes) => '';

  @override
  List<int> hexToBytes(String hex) => const [];

  @override
  List<int> base64ToBytes(String base64) => const [];
}

class _RecordingDelegate implements TkwfContextDelegate {
  _RecordingDelegate(this.transport);

  @override
  TkwfTransport transport;
  String? sessionKey;
  String? bearerToken;
  final List<Object> dispatched = [];

  @override
  ({String? sessionKey, String? bearerToken}) resolveAuth() =>
      (sessionKey: sessionKey, bearerToken: bearerToken);

  @override
  Future<void> dispatchError(Object error) async {
    dispatched.add(error);
  }
}
