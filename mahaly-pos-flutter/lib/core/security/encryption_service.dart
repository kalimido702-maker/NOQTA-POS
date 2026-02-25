/// ==================== Encryption Service ====================
/// AES-256 encryption for sensitive data.

import 'dart:convert';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart';
import 'package:crypto/crypto.dart';
import '../constants/app_config.dart';
import '../logging/logger_service.dart';

class EncryptionService {
  EncryptionService._();

  static late Encrypter _encrypter;
  static late IV _iv;
  static bool _isInitialized = false;

  /// Initialize encryption with a key
  static void initialize({String? customKey}) {
    try {
      final keyString = customKey ?? AppConfig.encryptionKey;

      // Generate 32-byte key from string using SHA-256
      final keyBytes = sha256.convert(utf8.encode(keyString)).bytes;
      final key = Key(Uint8List.fromList(keyBytes));

      // Generate IV from first 16 bytes of key hash
      final ivBytes = md5.convert(utf8.encode(keyString)).bytes;
      _iv = IV(Uint8List.fromList(ivBytes));

      _encrypter = Encrypter(AES(key, mode: AESMode.cbc));
      _isInitialized = true;

      AppLogger.info('Encryption service initialized');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to initialize encryption',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Encrypt a string
  static String encrypt(String plainText) {
    _ensureInitialized();
    try {
      final encrypted = _encrypter.encrypt(plainText, iv: _iv);
      return encrypted.base64;
    } catch (e, stackTrace) {
      AppLogger.error('Encryption failed', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Decrypt a string
  static String decrypt(String encryptedText) {
    _ensureInitialized();
    try {
      final encrypted = Encrypted.fromBase64(encryptedText);
      return _encrypter.decrypt(encrypted, iv: _iv);
    } catch (e, stackTrace) {
      AppLogger.error('Decryption failed', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Encrypt a map (converts to JSON first)
  static String encryptMap(Map<String, dynamic> data) {
    final jsonString = jsonEncode(data);
    return encrypt(jsonString);
  }

  /// Decrypt to a map
  static Map<String, dynamic> decryptMap(String encryptedText) {
    final jsonString = decrypt(encryptedText);
    return jsonDecode(jsonString) as Map<String, dynamic>;
  }

  /// Hash a string (one-way, for passwords)
  static String hash(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Verify a hash
  static bool verifyHash(String input, String hashedInput) {
    return hash(input) == hashedInput;
  }

  static void _ensureInitialized() {
    if (!_isInitialized) {
      initialize();
    }
  }
}
