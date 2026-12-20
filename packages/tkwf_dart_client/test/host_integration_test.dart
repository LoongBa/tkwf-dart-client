// v4.10.169 (D07D §8.2 / S3 review M-5): end-to-end wiring tests using the
// real TkwfHost + GraphQLTransport + package:http MockClient (no fake
// transport), covering login, session headers, tenant propagation, RPC event
// delivery into the host bus, response interceptor, 401 full chain, retry
// policy passthrough, heartbeat ping document, and custom-transport isolation.

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

const String _endpoint = 'https://api.example.test/graphql';
const String _sessionKey = 'int-session';

http.Response _jsonResponse(
  Object body, [
  int status = 200,
  Map<String, String>? headers,
]) {
  return http.Response(
    jsonEncode(body),
    status,
    headers: <String, String>{
      'content-type': 'application/json',
      ...?headers,
    },
  );
}

String? _header(http.BaseRequest request, String name) {
  final lower = name.toLowerCase();
  for (final entry in request.headers.entries) {
    if (entry.key.toLowerCase() == lower) return entry.value;
  }
  return null;
}

String _queryOf(http.Request request) {
  final decoded = jsonDecode(request.body) as Map<String, dynamic>;
  return decoded['query'] as String;
}

Map<String, dynamic> _loginResponse({String sessionKey = 'sk_live'}) => {
      'data': {
        'loginByPassword': {
          'success': true,
          'userName': 'admin',
          'displayName': 'Admin',
          'sessionKey': sessionKey,
        }
      }
    };

void main() {
  group('TkwfHost + GraphQLTransport + MockClient', () {
    test(
        'login/query/logout flow: documents, auth headers, tenant header, events into host bus',
        () async {
      final httpRequests = <http.Request>[];
      final rpcEvents = <RpcEventData>[];
      final responses = <ResponseContext>[];
      final storage = RecordingStorage();

      final client = MockClient((request) async {
        httpRequests.add(request);
        final query = _queryOf(request);
        if (query.contains('loginByPassword')) {
          return _jsonResponse(_loginResponse());
        }
        if (query.contains('logout')) {
          return _jsonResponse({
            'data': {
              'logout': {'success': true}
            }
          });
        }
        return _jsonResponse({
          'data': {
            'ping': {'success': true, 'isAuthenticated': true}
          },
          'extensions': {
            'tkwf': {
              'events': [
                {
                  'name': 'order.updated',
                  'type': 'domain',
                  'data': {'id': 42},
                  'timestamp': '2026-12-21T00:00:00Z',
                  'correlationId': 'corr-1',
                }
              ]
            }
          }
        });
      });

      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          endpoint: _endpoint,
          transportType: TkwfTransportType.graphql,
          storage: storage,
          httpClient: client,
          useSecureLogin: false,
          tenantId: 'tenant-a',
          onResponse: responses.add,
        ),
      );
      final unsubscribe = host.onEvent('order.updated', rpcEvents.add);
      await host.bootstrap();

      final payload = await host.guest.loginAs(
        userName: 'admin',
        password: 'pw',
      );
      expect(payload.success, isTrue);
      expect(host.isAuthenticated, isTrue);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      expect(storage.values.containsKey(_sessionKey), isTrue);

      final loginReq = httpRequests.single;
      expect(loginReq.method, 'POST');
      expect(loginReq.url.toString(), _endpoint);
      expect(_header(loginReq, 'content-type'), contains('application/json'));
      expect(_header(loginReq, 'x-tenant-id'), 'tenant-a');
      expect(_header(loginReq, 'x-session-key'), isNull);
      expect(_header(loginReq, 'authorization'), isNull);
      expect(
          _queryOf(loginReq),
          contains(
              'loginByPassword(userName: \$userName, password: \$password)'));
      expect(_queryOf(loginReq),
          contains('success userName displayName sessionKey'));

      final result = await host.user.queryRaw<Object?>(
        'ping',
        selection: 'success isAuthenticated',
      );
      expect((result as Map)['success'], isTrue);

      final queryReq = httpRequests.last;
      expect(_header(queryReq, 'x-session-key'), 'sk_live');
      expect(_header(queryReq, 'x-tenant-id'), 'tenant-a');
      expect(_header(queryReq, 'authorization'), isNull);
      expect(_queryOf(queryReq), 'query { ping { success isAuthenticated } }');
      expect(responses, hasLength(2));
      expect(responses.last.request.field, 'ping');
      expect(responses.last.events, hasLength(1));
      expect(rpcEvents, hasLength(1));
      expect(rpcEvents.single.name, 'order.updated');
      expect(rpcEvents.single.type, 'domain');
      expect(rpcEvents.single.correlationId, 'corr-1');
      expect(rpcEvents.single.data, {'id': 42});

      // Zone-scoped tenant overrides propagate through the real transport.
      await TkwfTenantScope.runWithTenant('tenant-b', () async {
        await host.user.queryRaw<Object?>('ping', selection: 'success');
      });
      expect(_header(httpRequests.last, 'x-tenant-id'), 'tenant-b');

      await TkwfTenantScope.runWithTenant(null, () async {
        await host.user.queryRaw<Object?>('ping', selection: 'success');
      });
      expect(_header(httpRequests.last, 'x-tenant-id'), isNull);

      unsubscribe();
      await host.user.logout();
      expect(host.isAuthenticated, isFalse);
      expect(storage.values.containsKey(_sessionKey), isFalse);
      final logoutReq = httpRequests.last;
      expect(_queryOf(logoutReq), contains('logout('));
      expect(_header(logoutReq, 'x-session-key'), 'sk_live');

      await host.dispose();
    });

    test('tenantIdProvider is wired through host options', () async {
      final tenants = <String?>[];
      var current = 'tenant-1';
      final client = MockClient((request) async {
        tenants.add(_header(request, 'x-tenant-id'));
        return _jsonResponse({
          'data': {
            'ping': {'success': true}
          }
        });
      });
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          endpoint: _endpoint,
          storage: RecordingStorage(),
          httpClient: client,
          tenantIdProvider: () => current,
        ),
      );
      await host.bootstrap();
      await host.guest.queryRaw<Object?>('ping', selection: 'success');
      current = 'tenant-2';
      await host.guest.queryRaw<Object?>('ping', selection: 'success');
      expect(tenants, ['tenant-1', 'tenant-2']);
      await host.dispose();
    });

    test(
        '401 through real transport clears session, emits authChanges and notifies after cleanup',
        () async {
      var reject = false;
      final storage = RecordingStorage();
      final client = MockClient((request) async {
        final query = _queryOf(request);
        if (query.contains('loginByPassword')) {
          return _jsonResponse(_loginResponse(sessionKey: 'sk_auth'));
        }
        if (reject) {
          return _jsonResponse(
            {'errorCode': 'AUTH_REQUIRED'},
            401,
          );
        }
        return _jsonResponse({
          'data': {
            'ping': {'success': true}
          }
        });
      });
      final authStates = <TkwfAuthState>[];
      final globalErrors = <DomainClientError>[];
      var authRequiredCalls = 0;
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          endpoint: _endpoint,
          storage: storage,
          httpClient: client,
          useSecureLogin: false,
          onAuthRequired: () => authRequiredCalls++,
          onGlobalError: globalErrors.add,
        ),
      );
      await host.bootstrap();
      host.authChanges.listen(authStates.add);
      await host.guest.loginAs(userName: 'admin', password: 'pw');
      expect(host.isAuthenticated, isTrue);
      reject = true;

      await expectLater(
        host.user.queryRaw<Object?>('ping', selection: 'success'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.httpStatus, 'httpStatus', 401)
            .having((e) => e.code, 'code', TkwfErrorCodes.authRequired)),
      );
      expect(host.isAuthenticated, isFalse);
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(host.currentUser, isNull);
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(authStates, [
        isA<TkwfSessionKeyAuth>(),
        const TkwfAuthUnauthenticated(),
      ]);
      expect(authRequiredCalls, 1);
      expect(globalErrors, hasLength(1));
      expect(globalErrors.single.code, TkwfErrorCodes.authRequired);
      expect(
        () => host.user,
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.authRequired)),
      );
      await host.dispose();
    });

    test('options.retry retries idempotent queries only through real transport',
        () async {
      var queryAttempts = 0;
      var mutationAttempts = 0;
      final client = MockClient((request) async {
        final query = _queryOf(request);
        if (query.startsWith('query')) {
          queryAttempts++;
          if (queryAttempts < 3) {
            return _jsonResponse({'errorCode': 'UPSTREAM_SERVICE_ERROR'}, 503);
          }
          return _jsonResponse({
            'data': {
              'ping': {'success': true}
            }
          });
        }
        mutationAttempts++;
        return http.Response('', 503);
      });
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          endpoint: _endpoint,
          storage: RecordingStorage(),
          httpClient: client,
          retry: const TkwfRetryConfig(
            maxAttempts: 3,
            baseDelaySeconds: 0,
            maxDelaySeconds: 0,
            jitter: false,
          ),
        ),
      );
      await host.bootstrap();
      final result =
          await host.guest.queryRaw<Object?>('ping', selection: 'success');
      expect((result as Map)['success'], isTrue);
      expect(queryAttempts, 3);

      await expectLater(
        host.guest.mutate<Object?>('doThing', selection: 'success'),
        throwsA(isA<DomainClientError>()
            .having((e) => e.httpStatus, 'httpStatus', 503)
            .having((e) => e.code, 'code', TkwfErrorCodes.serverError)),
      );
      expect(mutationAttempts, 1);
      await host.dispose();
    });

    test('heartbeat default handler pings via real GraphQLTransport', () async {
      final trap = TimerTrap();
      await runZoned(() async {
        final requests = <http.Request>[];
        final client = MockClient((request) async {
          requests.add(request);
          return _jsonResponse({
            'data': {
              'ping': {
                'success': true,
                'isAuthenticated': true,
                'userName': 'admin',
                'sessionKey': 'sk_hb',
              }
            }
          });
        });
        final storage = RecordingStorage(seed: {
          _sessionKey: jsonEncode({'sessionKey': 'sk_hb', 'userName': 'admin'}),
        });
        final host = TkwfHost.init(
          storageKey: _sessionKey,
          contracts: emptyContracts(),
          options: TkwfOptions(
            endpoint: _endpoint,
            storage: storage,
            httpClient: client,
            heartbeat: const TkwfHeartbeatConfig(),
          ),
        );
        await host.bootstrap();
        expect(trap.periodicTimers, hasLength(1));
        final timer = trap.periodicTimers.single;
        timer.fire();
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(requests, hasLength(1));
        expect(
          _queryOf(requests.single),
          'mutation { ping { success isAuthenticated userName sessionKey } }',
        );
        expect(_header(requests.single, 'x-session-key'), 'sk_hb');
        await host.dispose();
        expect(timer.isActive, isFalse);
      }, zoneSpecification: trap.spec);
    });

    test('injected custom transport bypasses event-bus wiring', () async {
      final transport = TkwfMockTransport((_) async => {
            'data': {
              'ping': {'success': true}
            },
            'extensions': {
              'tkwf': {
                'events': [
                  {
                    'name': 'order.updated',
                    'type': 'domain',
                    'data': {},
                    'timestamp': '2026-12-21T00:00:00Z',
                  }
                ]
              }
            }
          });
      final received = <RpcEventData>[];
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          transport: transport,
          storage: RecordingStorage(),
        ),
      );
      host.onEvent('order.updated', received.add);
      await host.bootstrap();
      final result =
          await host.guest.queryRaw<Object?>('ping', selection: 'success');
      expect((result as Map)['success'], isTrue);
      expect(received, isEmpty);
      await host.dispose();
    });
  });
}
