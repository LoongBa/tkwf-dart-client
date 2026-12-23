import 'dart:async';
import 'dart:convert';

import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';

import 'support/test_helpers.dart';

const String _sessionKey = 'session';

TkwfHost _createHost({
  required TkwfTransport transport,
  RecordingStorage? storage,
  TkwfContracts? contracts,
  TkwfOptions options = const TkwfOptions(),
}) {
  return TkwfHost.init(
    storageKey: _sessionKey,
    contracts: contracts ?? emptyContracts(),
    options: TkwfOptions(
      storage: storage ?? RecordingStorage(),
      transport: transport,
      useSecureLogin: false,
      onGlobalError: options.onGlobalError,
      onAuthRequired: options.onAuthRequired,
      onAuthFailed: options.onAuthFailed,
      onServiceError: options.onServiceError,
      onUnauthorized: options.onUnauthorized,
      heartbeat: options.heartbeat,
      tenantId: options.tenantId,
      tenantIdProvider: options.tenantIdProvider,
    ),
  );
}

Map<String, dynamic> _loginBody({
  bool success = true,
  String userName = 'admin',
  String displayName = 'Admin',
  String sessionKey = 'sk_1',
}) =>
    {
      'data': {
        'loginByPassword': {
          'success': success,
          'userName': userName,
          'displayName': displayName,
          'sessionKey': sessionKey,
        }
      }
    };

class _FakeCrypto implements TkwfCryptoApi {
  final List<Object?> calls = [];
  int pbkdf2Iterations = 0;
  List<int> pbkdf2Result = List<int>.generate(32, (i) => i);
  String hmacResult = 'signed-hex';

  @override
  Future<List<int>> pbkdf2(
      String password, String saltHex, int iterations) async {
    calls.add(['pbkdf2', password, saltHex, iterations]);
    pbkdf2Iterations = iterations;
    return pbkdf2Result;
  }

  @override
  Future<String> hmac(List<int> keyBytes, String tokenBase64) async {
    calls.add(['hmac', keyBytes, tokenBase64]);
    return hmacResult;
  }

  @override
  String randomSalt() => 'aa' * 32;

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

class _SlowWriteStorage extends RecordingStorage {
  Completer<void>? writeGate;

  @override
  Future<void> write(String key, String value) async {
    final gate = writeGate;
    if (gate != null) await gate.future;
    await super.write(key, value);
  }
}

/// Storage whose delete pauses on a gate, recording start/finish events so
/// tests can assert callback ordering relative to persistence completion.
class _GatedDeleteStorage extends RecordingStorage {
  _GatedDeleteStorage(this.events);

  final List<String> events;
  Completer<void>? deleteGate;

  @override
  Future<void> delete(String key) async {
    events.add('delete-start');
    final gate = deleteGate;
    if (gate != null) await gate.future;
    await super.delete(key);
    events.add('delete-done');
  }
}

void main() {
  group('TkwfHost lifecycle', () {
    test(
        'init performs no IO; bootstrap reads storage once and restores session',
        () async {
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({
          'sessionKey': 'sk_1',
          'userName': 'admin',
          'displayName': 'Admin',
        }),
      });
      final transport = TkwfMockTransport((_) => {'data': {}});
      final host = _createHost(transport: transport, storage: storage);
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      expect(storage.readCount, 0);
      expect(host.authState, const TkwfAuthUninitialized());
      expect(host.isAuthenticated, isFalse);
      expect(host.currentUser, isNull);

      await host.bootstrap();

      expect(storage.readCount, 1);
      expect(
        states,
        [
          const TkwfAuthRestoring(),
          const TkwfSessionKeyAuth(
            sessionKey: 'sk_1',
            userName: 'admin',
            displayName: 'Admin',
          ),
        ],
      );
      expect(host.isAuthenticated, isTrue);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      final user = host.user;
      expect(user.userName, 'admin');
      expect(user.displayName, 'Admin');
      expect(user.sessionKey, 'sk_1');
      expect(storage.readCount, 1,
          reason: 'sync host.user must not read storage');

      await host.bootstrap();
      expect(storage.readCount, 1, reason: 'bootstrap is idempotent');
    });

    test('bootstrap without session emits restoring then unauthenticated',
        () async {
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: RecordingStorage(),
      );
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      await host.bootstrap();
      expect(states, [
        const TkwfAuthRestoring(),
        const TkwfAuthUnauthenticated(),
      ]);
      expect(host.authState, const TkwfAuthUnauthenticated());
    });

    test('concurrent bootstrap calls share one storage read (single-flight)',
        () async {
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({'sessionKey': 'sk_1'}),
      })
        ..readDelay = (() => const Duration(milliseconds: 20));
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: storage,
      );
      final first = host.bootstrap();
      final second = host.bootstrap();
      expect(storage.readCount, 1);
      await Future.wait([first, second]);
      expect(storage.readCount, 1);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
    });

    test('corrupted session JSON is cleared and reported via onGlobalError',
        () async {
      final diagnostics = <DomainClientError>[];
      final storage = RecordingStorage(seed: {_sessionKey: '{not-json'});
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: storage,
        options: TkwfOptions(onGlobalError: diagnostics.add),
      );
      await host.bootstrap();
      expect(storage.deleteCount, 1);
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(diagnostics, hasLength(1));
      expect(diagnostics.single.code, TkwfErrorCodes.unknown);
      expect(diagnostics.single.cause, isA<FormatException>());
      expect(host.authState, const TkwfAuthUnauthenticated());
    });

    test(
        'session JSON carrying both sessionKey and externalSession is rejected as corrupted',
        () async {
      final diagnostics = <DomainClientError>[];
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({
          'sessionKey': 'sk_1',
          'externalSession': {'accessToken': 'jwt_1', 'refreshToken': 'r'},
        }),
      });
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: storage,
        options: TkwfOptions(onGlobalError: diagnostics.add),
      );
      await host.bootstrap();
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(diagnostics, hasLength(1));
      expect(diagnostics.single.cause, isA<FormatException>());
      expect(host.authState, const TkwfAuthUnauthenticated());
    });

    test('valid JSON without a usable session is cleared and reported (m-11)',
        () async {
      for (final raw in <String>[
        // N-6: empty/whitespace storage values are stale and cleared too.
        '',
        '   ',
        '{}',
        '{"sessionKey":""}',
        jsonEncode({'externalSession': <String, Object?>{}}),
        jsonEncode({
          'externalSession': {'accessToken': '', 'refreshToken': 'r'}
        }),
      ]) {
        final diagnostics = <DomainClientError>[];
        final storage = RecordingStorage(seed: {_sessionKey: raw});
        final host = _createHost(
          transport: TkwfMockTransport((_) => {'data': {}}),
          storage: storage,
          options: TkwfOptions(onGlobalError: diagnostics.add),
        );
        await host.bootstrap();
        expect(storage.deleteCount, 1, reason: raw);
        expect(storage.values.containsKey(_sessionKey), isFalse, reason: raw);
        expect(diagnostics, hasLength(1), reason: raw);
        expect(diagnostics.single.code, TkwfErrorCodes.unknown, reason: raw);
        expect(
          diagnostics.single.message,
          contains('no usable session'),
          reason: raw,
        );
        expect(diagnostics.single.cause, isNull, reason: raw);
        expect(host.authState, const TkwfAuthUnauthenticated(), reason: raw);
      }
    });

    test('storage read error propagates and allows retry', () async {
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({'sessionKey': 'sk_1'}),
      })
        ..readErrorOnce = StateError('disk offline');
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: storage,
      );
      await expectLater(host.bootstrap(), throwsA(isA<StateError>()));
      expect(host.authState, const TkwfAuthUninitialized());
      await host.bootstrap();
      expect(storage.readCount, 2);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      await host.bootstrap();
      expect(storage.readCount, 2);
    });

    test(
        'user accessor guards: StateError before bootstrap, AUTH_REQUIRED without session',
        () async {
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
      );
      expect(
        () => host.user,
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            contains('before bootstrap()'),
          ),
        ),
      );
      expect(host.guest, isA<DomainClientUser>());
      await host.bootstrap();
      expect(
        () => host.user,
        throwsA(
          isA<DomainClientError>()
              .having((e) => e.code, 'code', TkwfErrorCodes.authRequired)
              .having((e) => e.message, 'message', contains('No session')),
        ),
      );
    });

    test('dispose is idempotent, closes transport and clears event bus',
        () async {
      final transport = ClosableTransport((_) => {'data': {}});
      final host = _createHost(transport: transport);
      host.onEvent('demo', (_) {});
      expect(host.getEventBus().isEmpty, isFalse);
      await host.dispose();
      await host.dispose();
      expect(transport.closeCount, 1);
      expect(host.getEventBus().isEmpty, isTrue);
    });
  });

  group('TkwfHost auth flow', () {
    test('login/logout emits authChanges and persists session', () async {
      final requests = <TkwfRequest>[];
      final storage = RecordingStorage();
      final transport = TkwfMockTransport((request) async {
        requests.add(request);
        switch (request.field) {
          case 'loginByPassword':
            return _loginBody();
          case 'logout':
            return {
              'data': {
                'logout': {'success': true}
              }
            };
          default:
            throw StateError('Unexpected operation ${request.field}');
        }
      });
      final host = _createHost(transport: transport, storage: storage);
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      await host.bootstrap();

      final payload = await host.guest.loginAs(
        userName: 'admin',
        password: 'secret',
      );
      expect(payload.success, isTrue);
      expect(payload.sessionKey, 'sk_1');
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      expect(host.isAuthenticated, isTrue);
      expect(host.currentUser, isNotNull);
      final loginReq = requests.single;
      expect(loginReq.kind, TkwfOperationKind.mutation);
      expect(loginReq.variables, {'userName': 'admin', 'password': 'secret'});
      expect(loginReq.selection, contains('sessionKey'));
      final stored =
          jsonDecode(storage.values[_sessionKey]!) as Map<String, dynamic>;
      expect(stored['sessionKey'], 'sk_1');
      expect(stored['userName'], 'admin');

      final capturedUser = host.user;
      await capturedUser.logout();
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(host.currentUser, isNull);
      final logoutReq = requests.last;
      expect(logoutReq.field, 'logout');
      expect(logoutReq.kind, TkwfOperationKind.mutation);
      expect(logoutReq.sessionKey, 'sk_1');
      expect(states, [
        const TkwfAuthRestoring(),
        const TkwfAuthUnauthenticated(),
        const TkwfSessionKeyAuth(
          sessionKey: 'sk_1',
          userName: 'admin',
          displayName: 'Admin',
        ),
        const TkwfAuthUnauthenticated(),
      ]);
    });

    test('failed login payload does not persist or change authState', () async {
      final storage = RecordingStorage();
      final host = _createHost(
        transport: TkwfMockTransport((_) => _loginBody(success: false)),
        storage: storage,
      );
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      await host.bootstrap();
      states.clear();
      final payload = await host.guest.loginAs(
        userName: 'admin',
        password: 'wrong',
      );
      expect(payload.success, isFalse);
      expect(storage.writeCount, 0);
      expect(states, isEmpty);
      expect(host.isAuthenticated, isFalse);
    });

    test('login awaits storage write boundary', () async {
      final storage = _SlowWriteStorage()..writeGate = Completer<void>();
      final host = _createHost(
        transport: TkwfMockTransport((_) => _loginBody()),
        storage: storage,
      );
      await host.bootstrap();
      var completed = false;
      final loginFuture = host.guest
          .loginAs(userName: 'admin', password: 'secret')
          .then((_) => completed = true);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(completed, isFalse);
      expect(storage.writeCount, 0);
      storage.writeGate!.complete();
      await loginFuture;
      expect(completed, isTrue);
      expect(storage.writeCount, 1);
    });

    test('loginByContext sends default input fields and variableTypes',
        () async {
      final requests = <TkwfRequest>[];
      final host = _createHost(
        transport: TkwfMockTransport((request) async {
          requests.add(request);
          return {
            'data': {
              'loginByContext': {
                'success': true,
                'userName': 'admin',
                'sessionKey': 'sk_ctx',
              }
            }
          };
        }),
      );
      await host.bootstrap();
      await host.guest.loginByContext(
        'admin',
        'credential',
        authInfo: 'info',
        deviceId: 'dev-1',
      );
      final req = requests.single;
      expect(req.field, 'loginByContext');
      expect(req.kind, TkwfOperationKind.mutation);
      expect(req.variableTypes, {'input': 'LoginContextInput!'});
      expect(req.variables, {
        'input': {
          'userName': 'admin',
          'credential': 'credential',
          'loginFrom': 'PC_WEB',
          'authType': 'PASSWORD',
          'authInfo': 'info',
          'deviceId': 'dev-1',
        }
      });
      expect(host.authState, isA<TkwfSessionKeyAuth>());
    });

    test('loginSecure performs challenge → PBKDF2 → HMAC → loginByContext',
        () async {
      final requests = <TkwfRequest>[];
      final phases = <String>[];
      final crypto = _FakeCrypto();
      final host = _createHost(
        transport: TkwfMockTransport((request) async {
          requests.add(request);
          if (request.field == 'requestChallenge') {
            return {
              'data': {
                'requestChallenge': {
                  'challengeToken': 'token-b64',
                  'salt': '00112233',
                  'iterations': 1000,
                }
              }
            };
          }
          if (request.field == 'loginByContext') {
            return {
              'data': {
                'loginByContext': {
                  'success': true,
                  'userName': 'admin',
                  'sessionKey': 'sk_secure',
                }
              }
            };
          }
          throw StateError('Unexpected operation ${request.field}');
        }),
      );
      final hostWithCrypto = host;
      await hostWithCrypto.bootstrap();
      final payload = await hostWithCrypto.guest.loginSecure(
        'admin',
        'pw',
        crypto: crypto,
        iterations: 42,
        onProgress: phases.add,
      );
      expect(payload.sessionKey, 'sk_secure');
      expect(phases, ['hashing', 'signing', 'submitting']);
      expect(requests, hasLength(2));
      expect(requests[0].field, 'requestChallenge');
      expect(requests[0].kind, TkwfOperationKind.query);
      expect(requests[0].variables, {'userName': 'admin'});
      expect(requests[0].selection, 'challengeToken salt iterations');
      expect(requests[1].field, 'loginByContext');
      final input =
          (requests[1].variables!['input'] as Map).cast<String, dynamic>();
      expect(input['authType'], 'SECURE_PASSWORD');
      expect(input['credential'], 'signed-hex');
      expect(input['authInfo'], 'token-b64');
      expect(crypto.calls[0], ['pbkdf2', 'pw', '00112233', 42]);
      final hmacCall = crypto.calls[1] as List<Object?>;
      expect(hmacCall[0], 'hmac');
      expect(hmacCall[1], crypto.pbkdf2Result);
      expect(hmacCall[2], 'token-b64');
    });

    test('registerSecure salts, hashes and submits input', () async {
      final requests = <TkwfRequest>[];
      final crypto = _FakeCrypto();
      final host = _createHost(
        transport: TkwfMockTransport((request) async {
          requests.add(request);
          return {
            'data': {
              'registerSecure': {'success': true, 'message': 'ok'}
            }
          };
        }),
      );
      await host.bootstrap();
      final result = await host.guest.registerSecure(
        'alice',
        'pw',
        crypto: crypto,
        iterations: 5,
      );
      expect(result.success, isTrue);
      expect(result.message, 'ok');
      final req = requests.single;
      expect(req.field, 'registerSecure');
      expect(req.kind, TkwfOperationKind.query);
      expect(req.variableTypes, {'input': 'RegisterSecureInput!'});
      final input = (req.variables!['input'] as Map).cast<String, dynamic>();
      expect(input['userName'], 'alice');
      expect(input['salt'], 'aa' * 32);
      expect(input['clientHash'], crypto.bytesToHex(crypto.pbkdf2Result));
      expect(crypto.pbkdf2Iterations, 5);
    });

    test(
        'sessionKey 401 clears session/storage once and dedupes onAuthRequired',
        () async {
      var throwAuth = false;
      final storage = RecordingStorage();
      final transport = TkwfMockTransport((request) async {
        if (request.field == 'loginByPassword') return _loginBody();
        if (throwAuth) {
          throw DomainClientError(
            '未登录或会话已过期',
            TkwfErrorCodes.authRequired,
            httpStatus: 401,
          );
        }
        return {'data': {}};
      });
      var authRequiredCalls = 0;
      final globalErrors = <DomainClientError>[];
      final host = _createHost(
        transport: transport,
        storage: storage,
        options: TkwfOptions(
          onAuthRequired: () => authRequiredCalls++,
          onGlobalError: globalErrors.add,
        ),
      );
      await host.bootstrap();
      await host.guest.loginAs(userName: 'admin', password: 'x');
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      final user = host.user;
      throwAuth = true;
      storage.deleteDelay = (() => const Duration(milliseconds: 20));

      final results = await Future.wait([
        user
            .queryRaw<Object?>('explode')
            .then<Object?>((v) => v, onError: (e) => e),
        user
            .queryRaw<Object?>('explode')
            .then<Object?>((v) => v, onError: (e) => e),
      ]);
      expect(results, everyElement(isA<DomainClientError>()));
      expect(storage.deleteCount, 1);
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(authRequiredCalls, 1);
      expect(globalErrors, hasLength(2));
      expect(states, [const TkwfAuthUnauthenticated()]);
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(host.currentUser, isNull);

      // A fresh login resets the dedupe flag so a later expiry notifies again.
      throwAuth = false;
      storage.deleteDelay = null;
      await host.guest.loginAs(userName: 'admin', password: 'x');
      throwAuth = true;
      await expectLater(
          user.queryRaw<Object?>('explode'), throwsA(isA<DomainClientError>()));
      expect(authRequiredCalls, 2);
    });

    test(
        'storage write failure during login keeps session/authChanges consistent',
        () async {
      final storage = RecordingStorage()
        ..writeErrorOnce = StateError('disk full');
      final host = _createHost(
        transport: TkwfMockTransport((_) => _loginBody()),
        storage: storage,
      );
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      await host.bootstrap();
      states.clear();

      await expectLater(
        host.guest.loginAs(userName: 'admin', password: 'secret'),
        throwsA(isA<StateError>()),
      );
      expect(host.isAuthenticated, isFalse);
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(host.currentUser, isNull);
      expect(states, isEmpty);
      expect(storage.values.containsKey(_sessionKey), isFalse);

      // Retrying after storage recovers succeeds and emits once.
      final payload =
          await host.guest.loginAs(userName: 'admin', password: 'secret');
      expect(payload.success, isTrue);
      expect(host.isAuthenticated, isTrue);
      expect(storage.values.containsKey(_sessionKey), isTrue);
      expect(states, [isA<TkwfSessionKeyAuth>()]);
    });

    test(
        'storage delete failure during logout keeps session/authChanges consistent',
        () async {
      final storage = RecordingStorage();
      final host = _createHost(
        transport: TkwfMockTransport((request) async {
          if (request.field == 'loginByPassword') return _loginBody();
          if (request.field == 'logout') {
            return {
              'data': {
                'logout': {'success': true}
              }
            };
          }
          return {'data': {}};
        }),
        storage: storage,
      );
      await host.bootstrap();
      await host.guest.loginAs(userName: 'admin', password: 'secret');
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      storage.deleteErrorOnce = StateError('delete failed');

      await expectLater(host.user.logout(), throwsA(isA<StateError>()));
      expect(host.isAuthenticated, isTrue);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      expect(host.currentUser, isNotNull);
      expect(states, isEmpty);
      expect(storage.values.containsKey(_sessionKey), isTrue);

      await host.user.logout();
      expect(host.isAuthenticated, isFalse);
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(states, [const TkwfAuthUnauthenticated()]);
      expect(storage.values.containsKey(_sessionKey), isFalse);
    });

    test(
        'concurrent 401 cleanup joins one delete; onAuthRequired fires after delete completes',
        () async {
      final events = <String>[];
      final storage = _GatedDeleteStorage(events);
      final host = _createHost(
        transport: TkwfMockTransport((request) async {
          if (request.field == 'loginByPassword') return _loginBody();
          throw DomainClientError(
            'session expired',
            TkwfErrorCodes.authExpired,
            httpStatus: 401,
          );
        }),
        storage: storage,
        options:
            TkwfOptions(onAuthRequired: () => events.add('onAuthRequired')),
      );
      await host.bootstrap();
      await host.guest.loginAs(userName: 'admin', password: 'secret');
      host.authChanges
          .listen((state) => events.add('auth:${state.runtimeType}'));
      storage.deleteGate = Completer<void>();

      final user = host.user;
      final first = user
          .queryRaw<Object?>('a')
          .then<Object?>((v) => v, onError: (e) => e);
      final second = user
          .queryRaw<Object?>('b')
          .then<Object?>((v) => v, onError: (e) => e);
      for (var i = 0; i < 500 && !events.contains('delete-start'); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 1));
      }
      expect(events, ['delete-start']);
      events.add('before-gate');
      storage.deleteGate!.complete();
      final results = await Future.wait([first, second]);

      expect(results, everyElement(isA<DomainClientError>()));
      expect(storage.deleteCount, 1);
      expect(storage.values.containsKey(_sessionKey), isFalse);
      expect(events, [
        'delete-start',
        'before-gate',
        'delete-done',
        'auth:TkwfAuthUnauthenticated',
        'onAuthRequired',
      ]);
      expect(host.authState, const TkwfAuthUnauthenticated());
    });

    test(
        'storage delete failure on 401 cleanup preserves session and skips onAuthRequired',
        () async {
      var throwAuth = false;
      final storage = RecordingStorage();
      final transport = TkwfMockTransport((request) async {
        if (request.field == 'loginByPassword') return _loginBody();
        if (throwAuth) {
          throw DomainClientError(
            '未登录或会话已过期',
            TkwfErrorCodes.authRequired,
            httpStatus: 401,
          );
        }
        return {'data': {}};
      });
      var authRequiredCalls = 0;
      final globalErrors = <DomainClientError>[];
      final host = _createHost(
        transport: transport,
        storage: storage,
        options: TkwfOptions(
          onAuthRequired: () => authRequiredCalls++,
          onGlobalError: globalErrors.add,
        ),
      );
      await host.bootstrap();
      await host.guest.loginAs(userName: 'admin', password: 'secret');
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      throwAuth = true;
      storage.deleteErrorOnce = StateError('storage unavailable');

      await expectLater(
          host.user.queryRaw<Object?>('explode'), throwsA(isA<StateError>()));
      expect(authRequiredCalls, 0);
      expect(host.isAuthenticated, isTrue);
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      expect(host.currentUser, isNotNull);
      expect(states, isEmpty);
      expect(storage.values.containsKey(_sessionKey), isTrue);
      expect(globalErrors, hasLength(1));
      expect(globalErrors.single.code, TkwfErrorCodes.authRequired);
    });

    test('externalJwt 401 keeps refreshToken and session', () async {
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({
          'sessionKey': null,
          'externalSession': {
            'accessToken': 'jwt_1',
            'refreshToken': 'refresh_1',
            'expiresAt': 123,
          }
        }),
      });
      var throwAuth = false;
      final requests = <TkwfRequest>[];
      final transport = TkwfMockTransport((request) async {
        requests.add(request);
        if (throwAuth) {
          throw DomainClientError(
            'Session expired',
            TkwfErrorCodes.authExpired,
            httpStatus: 401,
          );
        }
        return {
          'data': {
            'ping': {'success': true, 'isAuthenticated': true}
          }
        };
      });
      var authRequiredCalls = 0;
      final host = _createHost(
        transport: transport,
        storage: storage,
        options: TkwfOptions(onAuthRequired: () => authRequiredCalls++),
      );
      await host.bootstrap();
      expect(host.authState, isA<TkwfExternalJwtAuth>());
      final auth = host.authState as TkwfExternalJwtAuth;
      expect(auth.externalSession.accessToken, 'jwt_1');
      expect(auth.externalSession.refreshToken, 'refresh_1');

      await host.user.queryRaw<Object?>('ping');
      final pingReq = requests.last;
      expect(pingReq.sessionKey, isNull);
      expect(pingReq.bearerToken, 'jwt_1');

      throwAuth = true;
      await expectLater(
        host.user.queryRaw<Object?>('explode'),
        throwsA(isA<DomainClientError>()),
      );
      expect(authRequiredCalls, 1);
      expect(storage.deleteCount, 0);
      final stored =
          jsonDecode(storage.values[_sessionKey]!) as Map<String, dynamic>;
      expect(stored['externalSession']['refreshToken'], 'refresh_1');
      expect(host.authState, isA<TkwfExternalJwtAuth>());
      expect(host.currentUser, isNotNull);
    });

    test('loginByExternal validates input and requires an external transport',
        () async {
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
      );
      await host.bootstrap();
      await expectLater(
        host.guest.loginByExternal('  ', {'code': 'abc'}),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
      await expectLater(
        host.guest.loginByExternal('wechat', {}),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.invalidArgument)),
      );
      await expectLater(
        host.guest.loginByExternal('wechat', {'code': 'abc'}),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.externalLoginFailed)
            .having((e) => e.message, 'message', contains('REST channel'))),
      );
    });

    test('loginByExternal + refreshJwt establish and maintain external session',
        () async {
      final storage = RecordingStorage();
      final external = FakeExternalTransport(
        loginResult: () => const ExternalLoginResult(
          accessToken: 'jwt_a',
          refreshToken: 'refresh_a',
          tokenType: 'Bearer',
          expiresIn: 3600,
        ),
        refreshResult: () => const ExternalLoginResult(
          accessToken: 'jwt_b',
          refreshToken: 'refresh_b',
          tokenType: 'Bearer',
          expiresIn: 1800,
        ),
      );
      final requests = <TkwfRequest>[];
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          storage: storage,
          transport: TkwfMockTransport((request) async {
            requests.add(request);
            return {
              'data': {'afterExternal': true}
            };
          }),
          externalLoginTransport: external,
        ),
      );
      final states = <TkwfAuthState>[];
      host.authChanges.listen(states.add);
      await host.bootstrap();
      final externalCallOptions = TkwfCallOptions(
        timeoutMs: 1500,
        tenantId: const TenantSpecific('external-tenant'),
        idempotencyKey: 'external-login-key',
      );
      final result = await host.guest.loginByExternal(
        ' wechat ',
        {'ticket': 't-1'},
        options: externalCallOptions,
      );
      expect(result.accessToken, 'jwt_a');
      expect(external.calls.first['channelType'], 'wechat');
      expect(external.calls.first['options'], same(externalCallOptions));
      expect(host.authState, isA<TkwfExternalJwtAuth>());
      expect(states.last, isA<TkwfExternalJwtAuth>());
      final stored =
          jsonDecode(storage.values[_sessionKey]!) as Map<String, dynamic>;
      expect(stored['sessionKey'], isNull);
      expect(stored['externalSession']['accessToken'], 'jwt_a');

      await host.user.queryRaw<Object?>('afterExternal');
      expect(requests.last.bearerToken, 'jwt_a');
      expect(requests.last.sessionKey, isNull);

      final refreshOptions = TkwfCallOptions(
        timeoutMs: 1600,
        idempotencyKey: 'refresh-key',
      );
      await host.user.refreshJwt(options: refreshOptions);
      expect(external.calls.last['op'], 'refreshToken');
      expect(external.calls.last['refreshToken'], 'refresh_a');
      expect(external.calls.last['options'], same(refreshOptions));
      final current = host.authState as TkwfExternalJwtAuth;
      expect(current.externalSession.accessToken, 'jwt_b');
      expect(current.externalSession.refreshToken, 'refresh_b');

      // JWT_SESSION_INVALID clears the external session.
      external.refreshError = DomainClientError(
        'invalid',
        TkwfErrorCodes.jwtSessionInvalid,
        httpStatus: 401,
      );
      await expectLater(
        host.user.refreshJwt(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.jwtSessionInvalid)),
      );
      expect(host.authState, const TkwfAuthUnauthenticated());
      expect(storage.values.containsKey(_sessionKey), isFalse);
    });

    test('refreshJwt network error keeps external session', () async {
      final external = FakeExternalTransport(
        loginResult: () => const ExternalLoginResult(
          accessToken: 'jwt_a',
          refreshToken: 'refresh_a',
          tokenType: 'Bearer',
          expiresIn: 3600,
        ),
        refreshResult: () => const ExternalLoginResult(
          accessToken: 'jwt_b',
          refreshToken: 'refresh_b',
          tokenType: 'Bearer',
          expiresIn: 1800,
        ),
      );
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({
          'externalSession': {
            'accessToken': 'jwt_a',
            'refreshToken': 'refresh_a'
          }
        }),
      });
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          storage: storage,
          transport: TkwfMockTransport((_) => {'data': {}}),
          externalLoginTransport: external,
        ),
      );
      await host.bootstrap();
      external.refreshError = DomainClientError(
        'offline',
        TkwfErrorCodes.networkError,
      );
      await expectLater(
        host.user.refreshJwt(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.networkError)),
      );
      expect(host.authState, isA<TkwfExternalJwtAuth>());
      expect(
        (host.authState as TkwfExternalJwtAuth).externalSession.accessToken,
        'jwt_a',
      );
    });

    test('refreshJwt without external session fails loud', () async {
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
      );
      await host.bootstrap();
      await expectLater(
        host.guest.refreshJwt(),
        throwsA(isA<DomainClientError>()
            .having((e) => e.code, 'code', TkwfErrorCodes.jwtSessionInvalid)),
      );
    });

    test('sessionKey and externalSession are mutually exclusive across logins',
        () async {
      final storage = RecordingStorage();
      final external = FakeExternalTransport(
        loginResult: () => const ExternalLoginResult(
          accessToken: 'jwt_x',
          refreshToken: 'refresh_x',
          tokenType: 'Bearer',
          expiresIn: 60,
        ),
        refreshResult: () => const ExternalLoginResult(
          accessToken: 'jwt_y',
          refreshToken: 'refresh_y',
          tokenType: 'Bearer',
          expiresIn: 60,
        ),
      );
      final host = TkwfHost.init(
        storageKey: _sessionKey,
        contracts: emptyContracts(),
        options: TkwfOptions(
          storage: storage,
          transport: TkwfMockTransport((request) async {
            if (request.field == 'loginByPassword') return _loginBody();
            return {'data': {}};
          }),
          externalLoginTransport: external,
          useSecureLogin: false,
        ),
      );
      await host.bootstrap();
      await host.guest.loginAs(userName: 'admin', password: 'x');
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      await host.guest.loginByExternal('github', {'code': 'c'});
      expect(host.authState, isA<TkwfExternalJwtAuth>());
      var stored =
          jsonDecode(storage.values[_sessionKey]!) as Map<String, dynamic>;
      expect(stored['sessionKey'], isNull);
      expect(stored['externalSession']['accessToken'], 'jwt_x');

      await host.guest.loginAs(userName: 'admin', password: 'x');
      expect(host.authState, isA<TkwfSessionKeyAuth>());
      stored = jsonDecode(storage.values[_sessionKey]!) as Map<String, dynamic>;
      expect(stored['sessionKey'], 'sk_1');
      expect(stored['externalSession'], isNull);
    });

    test('hot restart restores the same session state with a fresh host',
        () async {
      final storage = RecordingStorage();
      final host1 = _createHost(
        transport: TkwfMockTransport((request) async {
          if (request.field == 'loginByPassword') return _loginBody();
          return {'data': {}};
        }),
        storage: storage,
      );
      await host1.bootstrap();
      await host1.guest.loginAs(userName: 'admin', password: 'x');
      final stateBefore = host1.authState;

      final host2 = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        storage: storage,
      );
      await host2.bootstrap();
      expect(host2.authState, stateBefore);
      expect(host2.user.userName, 'admin');
      expect(storage.readCount, 2);
      expect(host2.isAuthenticated, isTrue);
    });
  });

  group('heartbeat, events and error handlers', () {
    test(
        'heartbeat timer only runs while authenticated and respects isActive/handler',
        () async {
      final trap = TimerTrap();
      var active = true;
      var handlerCalls = 0;
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({'sessionKey': 'sk_1'}),
      });
      final transport = TkwfMockTransport((request) async {
        if (request.field == 'logout') {
          return {
            'data': {
              'logout': {'success': true}
            }
          };
        }
        return {'data': {}};
      });
      await runZoned(() async {
        final host = _createHost(
          transport: transport,
          storage: storage,
          options: TkwfOptions(
            heartbeat: TkwfHeartbeatConfig(
              interval: const Duration(seconds: 10),
              handler: () async {
                handlerCalls++;
              },
              isActive: () => active,
            ),
          ),
        );
        await host.bootstrap();
        expect(trap.periodicTimers, hasLength(1));
        final timer = trap.periodicTimers.single;
        expect(timer.period, const Duration(minutes: 1));

        active = false;
        timer.fire();
        await Future<void>.delayed(Duration.zero);
        expect(handlerCalls, 0);

        active = true;
        timer.fire();
        await Future<void>.delayed(Duration.zero);
        expect(handlerCalls, 1);

        await host.user.logout();
        expect(timer.isActive, isFalse);
        await host.dispose();
      }, zoneSpecification: trap.spec);
    });

    test('heartbeat default handler pings and swallows failures', () async {
      final trap = TimerTrap();
      final requests = <TkwfRequest>[];
      var failPing = false;
      final transport = TkwfMockTransport((request) async {
        requests.add(request);
        if (request.field == 'ping') {
          if (failPing) {
            throw DomainClientError('offline', TkwfErrorCodes.networkError);
          }
          return {
            'data': {
              'ping': {
                'success': true,
                'isAuthenticated': true,
                'userName': 'admin',
                'sessionKey': 'sk_1'
              }
            }
          };
        }
        return {'data': {}};
      });
      final storage = RecordingStorage(seed: {
        _sessionKey: jsonEncode({'sessionKey': 'sk_1'}),
      });
      await runZoned(() async {
        final host = _createHost(
          transport: transport,
          storage: storage,
          options: const TkwfOptions(
            heartbeat: TkwfHeartbeatConfig(),
          ),
        );
        await host.bootstrap();
        final timer = trap.periodicTimers.single;
        expect(timer.period, const Duration(minutes: 5));
        timer.fire();
        await Future<void>.delayed(const Duration(milliseconds: 5));
        expect(requests.where((r) => r.field == 'ping'), hasLength(1));
        final ping = requests.firstWhere((r) => r.field == 'ping');
        expect(ping.kind, TkwfOperationKind.mutation);
        expect(ping.sessionKey, 'sk_1');
        expect(ping.selection, 'success isAuthenticated userName sessionKey');

        failPing = true;
        timer.fire();
        await Future<void>.delayed(const Duration(milliseconds: 5));
        await host.dispose();
        expect(timer.isActive, isFalse);
      }, zoneSpecification: trap.spec);
    });

    test(
        'onServiceError / onAuthFailed / onGlobalError are isolated and multi-subscriber',
        () async {
      var authFailed = 0;
      final serviceErrors = <DomainClientError>[];
      final globalA = <DomainClientError>[];
      final globalB = <DomainClientError>[];
      final host = _createHost(
        transport: TkwfMockTransport((_) => {'data': {}}),
        options: TkwfOptions(
          onAuthFailed: () => authFailed++,
          onServiceError: serviceErrors.add,
        ),
      );
      await host.bootstrap();
      final guest = host.guest;
      guest.onGlobalError((e) {
        globalA.add(e);
        throw StateError('handler failure must be isolated');
      });
      guest.onGlobalError(globalB.add);

      await host.dispatchError(
          DomainClientError('bad creds', TkwfErrorCodes.invalidCredentials));
      expect(authFailed, 1);
      expect(serviceErrors, isEmpty);
      expect(globalA, hasLength(1));
      expect(globalB, hasLength(1));

      await host.dispatchError(
          DomainClientError('service', TkwfErrorCodes.domainError));
      expect(serviceErrors, hasLength(1));
      expect(serviceErrors.single.code, TkwfErrorCodes.domainError);
      expect(globalA, hasLength(2));
      expect(globalB, hasLength(2));
    });
  });
}
