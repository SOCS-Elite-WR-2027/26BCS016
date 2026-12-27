import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Pure-Dart salted SHA-256 helper for optional local 4-digit PIN protection.
class PinHasher {
  PinHasher._();

  static String generateSalt([int length = 16]) {
    final rng = Random.secure();
    final bytes = List<int>.generate(length, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String hashPin(String pin, String salt) {
    final bytes = utf8.encode('$salt:$pin');
    return sha256.convert(bytes).toString();
  }

  static bool verifyPin(String pin, String salt, String expectedHash) {
    return hashPin(pin, salt) == expectedHash;
  }
}
