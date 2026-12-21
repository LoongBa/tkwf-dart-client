import 'dart:convert';
import 'dart:math';

import 'package:test/test.dart';
import 'package:tkwf_dart_client/tkwf_dart_client.dart';
import 'package:tkwf_dart_client/src/crypto.dart' as crypto_internal;

class _SequenceRandom implements Random {
  _SequenceRandom(this.values);
  final List<int> values;
  var index = 0;

  @override
  int nextInt(int max) {
    final value = values[index++];
    if (value < 0 || value >= max) {
      throw StateError('sequence value $value out of range for nextInt($max)');
    }
    return value;
  }

  @override
  double nextDouble() => throw UnimplementedError();

  @override
  bool nextBool() => throw UnimplementedError();
}

void main() {
  group('AuthCrypto PBKDF2-HMAC-SHA256 vectors', () {
    // Cross-SDK vectors (RFC-style PBKDF2-HMAC-SHA256, dkLen = 32 bytes).
    // TS AuthCrypto uses Web Crypto subtle.deriveBits with the same parameters.
    const saltHex = '73616c74'; // "salt"

    test('iteration 1', () async {
      final bytes = await AuthCrypto.instance.pbkdf2('password', saltHex, 1);
      expect(bytes, hasLength(32));
      expect(
        bytesToHex(bytes),
        '120fb6cffcf8b32c43e7225256c4f837a86548c92ccc35480805987cb70be17b',
      );
    });

    test('iteration 2', () async {
      final bytes = await pbkdf2('password', saltHex, 2);
      expect(
        bytesToHex(bytes),
        'ae4d0c95af6b46d32d0adff928f06dd02a303f8ef3c251dfd6e2d85a95474c43',
      );
    });

    test('iteration 4096', () async {
      final bytes = await const AuthCrypto().pbkdf2('password', saltHex, 4096);
      expect(
        bytesToHex(bytes),
        'c5e478d59288c841aa530db6845c4c8d962893a001ce4e11a4963873aa98134a',
      );
    });

    test('rejects iterations < 1', () async {
      await expectLater(
        AuthCrypto.instance.pbkdf2('password', saltHex, 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('long passwords are hashed to the HMAC block key', () async {
      final longPassword = 'p' * 70;
      final viaLong =
          await AuthCrypto.instance.pbkdf2(longPassword, saltHex, 1);
      expect(viaLong, hasLength(32));
      final again = await AuthCrypto.instance.pbkdf2(longPassword, saltHex, 1);
      expect(again, viaLong);
    });
  });

  group('AuthCrypto HMAC-SHA256 vectors', () {
    test('key 0x0b * 20 over "Hi There"', () async {
      final key = List<int>.filled(20, 0x0b);
      final token = base64Encode(utf8.encode('Hi There'));
      final digest = await AuthCrypto.instance.hmac(key, token);
      expect(
        digest,
        'b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7',
      );
      expect(await hmac(key, token), digest);
    });

    test('key "Jefe" over "what do ya want for nothing?"', () async {
      final key = utf8.encode('Jefe');
      final token = base64Encode(utf8.encode('what do ya want for nothing?'));
      expect(
        await AuthCrypto.instance.hmac(key, token),
        '5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843',
      );
    });
  });

  group('AuthCrypto helpers', () {
    test('hex and base64 conversions', () {
      expect(bytesToHex([0, 15, 255]), '000fff');
      expect(hexToBytes('000fff'), [0, 15, 255]);
      expect(AuthCrypto.instance.bytesToHex([1, 16]), '0110');
      expect(AuthCrypto.instance.hexToBytes('0110'), [1, 16]);
      expect(() => hexToBytes('abc'), throwsA(isA<FormatException>()));
      expect(() => hexToBytes('zz'), throwsA(isA<FormatException>()));
      expect(base64ToBytes('SGkgVGhlcmU='), utf8.encode('Hi There'));
      expect(AuthCrypto.instance.base64ToBytes('SGkgVGhlcmU='),
          utf8.encode('Hi There'));
    });

    test('randomSalt returns 64 lowercase hex chars and differs across calls',
        () {
      final first = AuthCrypto.instance.randomSalt();
      final second = AuthCrypto.instance.randomSalt();
      expect(first, matches(RegExp(r'^[0-9a-f]{64}$')));
      expect(second, matches(RegExp(r'^[0-9a-f]{64}$')));
      expect(first, isNot(second));
      expect(randomSalt(), hasLength(64));
    });

    test('randomCodeVerifier returns 43 RFC 7636 unreserved chars', () {
      final first = AuthCrypto.instance.randomCodeVerifier();
      final second = AuthCrypto.instance.randomCodeVerifier();
      final pattern = RegExp(r'^[A-Za-z0-9\-._~]{43}$');
      expect(first, matches(pattern));
      expect(second, matches(pattern));
      expect(first, isNot(second));
      expect(randomCodeVerifier(), hasLength(43));
    });

    test('randomCodeVerifier uses rejection sampling (discards bytes >= 198)',
        () {
      // 198/199/255 are rejected (>= 198); 0 -> 'A', 1 -> 'B', 2 -> 'C'.
      final supplied = <int>[
        198,
        199,
        255,
        0,
        1,
        2,
        ...List<int>.filled(40, 2)
      ];
      final rng = _SequenceRandom(supplied);
      final verifier = crypto_internal.codeVerifierFromRandom(rng);
      expect(verifier, hasLength(43));
      expect(verifier.startsWith('ABC'), isTrue);
      expect(verifier.substring(3), 'C' * 40);
      expect(rng.index, supplied.length);
    });
  });
}
