import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;

/// Pluggable crypto surface used by secure login / registration.
///
/// Mirrors ts-client `AuthCryptoApi`. Default implementation is [AuthCrypto]
/// (pure Dart `crypto` package; PBKDF2 offloaded to an isolate).
abstract class TkwfCryptoApi {
  /// PBKDF2-HMAC-SHA256 deriving 32 bytes from [password] + hex [saltHex].
  Future<List<int>> pbkdf2(String password, String saltHex, int iterations);

  /// HMAC-SHA256 over base64-decoded [tokenBase64], keyed by [keyBytes];
  /// returns lowercase hex (64 chars).
  Future<String> hmac(List<int> keyBytes, String tokenBase64);

  /// 32 random bytes encoded as lowercase hex (64 chars).
  String randomSalt();

  /// 43-char PKCE `code_verifier` (RFC 7636 unreserved charset).
  String randomCodeVerifier();

  String bytesToHex(List<int> bytes);

  List<int> hexToBytes(String hex);

  List<int> base64ToBytes(String base64);
}

/// Default [TkwfCryptoApi] implementation (pure Dart).
class AuthCrypto implements TkwfCryptoApi {
  const AuthCrypto();

  static const AuthCrypto instance = AuthCrypto();

  @override
  Future<List<int>> pbkdf2(
      String password, String saltHex, int iterations) async {
    if (iterations < 1) {
      throw ArgumentError.value(iterations, 'iterations', 'must be >= 1');
    }
    final salt = _hexToBytesImpl(saltHex);
    return Isolate.run(() => _pbkdf2Sync(password, salt, iterations));
  }

  @override
  Future<String> hmac(List<int> keyBytes, String tokenBase64) async {
    final token = _base64ToBytesImpl(tokenBase64);
    final digest = crypto.Hmac(crypto.sha256, keyBytes).convert(token);
    return _bytesToHexImpl(digest.bytes);
  }

  @override
  String randomSalt() => _randomSaltImpl();

  @override
  String randomCodeVerifier() => _randomCodeVerifierImpl();

  @override
  String bytesToHex(List<int> bytes) => _bytesToHexImpl(bytes);

  @override
  List<int> hexToBytes(String hex) => _hexToBytesImpl(hex);

  @override
  List<int> base64ToBytes(String base64) => _base64ToBytesImpl(base64);
}

/// Top-level PBKDF2-HMAC-SHA256 (32 bytes, block index 1).
Future<List<int>> pbkdf2(String password, String saltHex, int iterations) =>
    const AuthCrypto().pbkdf2(password, saltHex, iterations);

/// Top-level HMAC-SHA256 → lowercase hex.
Future<String> hmac(List<int> keyBytes, String tokenBase64) =>
    const AuthCrypto().hmac(keyBytes, tokenBase64);

List<int> _pbkdf2Sync(String password, List<int> salt, int iterations) {
  if (iterations < 1) {
    throw ArgumentError.value(iterations, 'iterations', 'must be >= 1');
  }
  List<int> key = utf8.encode(password);
  const blockSize = 64;
  if (key.length > blockSize) {
    key = crypto.sha256.convert(key).bytes;
  }
  final iKeyPad = Uint8List(blockSize);
  final oKeyPad = Uint8List(blockSize);
  for (var i = 0; i < blockSize; i++) {
    final k = i < key.length ? key[i] : 0;
    iKeyPad[i] = k ^ 0x36;
    oKeyPad[i] = k ^ 0x5c;
  }

  List<int> hmach(List<int> data) {
    final innerInput = Uint8List(blockSize + data.length)
      ..setRange(0, blockSize, iKeyPad)
      ..setRange(blockSize, blockSize + data.length, data);
    final inner = crypto.sha256.convert(innerInput).bytes;
    final outerInput = Uint8List(blockSize + inner.length)
      ..setRange(0, blockSize, oKeyPad)
      ..setRange(blockSize, blockSize + inner.length, inner);
    return crypto.sha256.convert(outerInput).bytes;
  }

  // Only dkLen = 32 is needed, so a single block (INT(1)) suffices.
  final firstBlock = Uint8List(salt.length + 4)
    ..setRange(0, salt.length, salt)
    ..[salt.length] = 0
    ..[salt.length + 1] = 0
    ..[salt.length + 2] = 0
    ..[salt.length + 3] = 1;
  var u = hmach(firstBlock);
  final result = Uint8List.fromList(u);
  for (var i = 1; i < iterations; i++) {
    u = hmach(u);
    for (var j = 0; j < result.length; j++) {
      result[j] ^= u[j];
    }
  }
  return result;
}

/// 32 random bytes encoded as lowercase hex (64 chars).
String _randomSaltImpl() {
  final rng = Random.secure();
  final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
  return _bytesToHexImpl(bytes);
}

/// 43-char PKCE `code_verifier` (unreserved charset `A-Za-z0-9-._~`).
///
/// Rejection sampling: discard bytes >= 198 (256 - 256 % 66) so each
/// unreserved character is equally likely (no modulo bias).
String _randomCodeVerifierImpl() => codeVerifierFromRandom(Random.secure());

/// Internal deterministic helper (not exported by the public barrel) used by
/// the rejection-sampling test with an injected [Random].
String codeVerifierFromRandom(Random rng) {
  const unreserved =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
  const alphabetSize = unreserved.length;
  const unbiasedLimit = 256 - (256 % alphabetSize); // 198
  final out = StringBuffer();
  while (out.length < 43) {
    final b = rng.nextInt(256);
    if (b < unbiasedLimit) {
      out.write(unreserved[b % alphabetSize]);
    }
  }
  return out.toString();
}

/// Byte list → lowercase hex.
String _bytesToHexImpl(List<int> bytes) {
  final out = StringBuffer();
  for (final b in bytes) {
    out.write((b & 0xff).toRadixString(16).padLeft(2, '0'));
  }
  return out.toString();
}

/// Lowercase hex → byte list.
List<int> _hexToBytesImpl(String hex) {
  if (hex.length % 2 != 0) {
    throw FormatException('Invalid hex string length', hex);
  }
  final bytes = Uint8List(hex.length ~/ 2);
  for (var i = 0; i < hex.length; i += 2) {
    final value = int.tryParse(hex.substring(i, i + 2), radix: 16);
    if (value == null) throw FormatException('Invalid hex string', hex);
    bytes[i ~/ 2] = value;
  }
  return bytes;
}

/// Standard base64 → byte list.
List<int> _base64ToBytesImpl(String base64) => base64Decode(base64);

/// 32 random bytes encoded as lowercase hex (64 chars).
String randomSalt() => _randomSaltImpl();

/// 43-char PKCE `code_verifier` (unreserved charset `A-Za-z0-9-._~`).
String randomCodeVerifier() => _randomCodeVerifierImpl();

/// Byte list → lowercase hex.
String bytesToHex(List<int> bytes) => _bytesToHexImpl(bytes);

/// Lowercase hex → byte list.
List<int> hexToBytes(String hex) => _hexToBytesImpl(hex);

/// Standard base64 → byte list.
List<int> base64ToBytes(String base64) => _base64ToBytesImpl(base64);
