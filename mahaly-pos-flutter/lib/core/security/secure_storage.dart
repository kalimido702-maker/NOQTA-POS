/// ==================== Secure Storage ====================
/// Encrypted key-value storage for sensitive data like tokens.

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../logging/logger_service.dart';

class SecureStorage {
  SecureStorage._();

  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // ==================== Keys ====================
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyLicenseKey = 'license_key';
  static const String keyDeviceId = 'device_id';
  static const String keyEncryptionKey = 'encryption_key';

  /// Write a value
  static Future<void> write({
    required String key,
    required String value,
  }) async {
    try {
      await _storage.write(key: key, value: value);
      AppLogger.debug('SecureStorage: Written key=$key');
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage write failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Read a value
  static Future<String?> read({required String key}) async {
    try {
      final value = await _storage.read(key: key);
      AppLogger.debug(
        'SecureStorage: Read key=$key, hasValue=${value != null}',
      );
      return value;
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage read failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Delete a value
  static Future<void> delete({required String key}) async {
    try {
      await _storage.delete(key: key);
      AppLogger.debug('SecureStorage: Deleted key=$key');
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage delete failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Delete all values
  static Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
      AppLogger.info('SecureStorage: Deleted all values');
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage deleteAll failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Check if a key exists
  static Future<bool> containsKey({required String key}) async {
    try {
      return await _storage.containsKey(key: key);
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage containsKey failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get all keys
  static Future<Map<String, String>> readAll() async {
    try {
      return await _storage.readAll();
    } catch (e, stackTrace) {
      AppLogger.error(
        'SecureStorage readAll failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  // ==================== Convenience Methods ====================

  /// Save auth tokens
  static Future<void> saveAuthTokens({
    required String authToken,
    String? refreshToken,
  }) async {
    await write(key: keyAuthToken, value: authToken);
    if (refreshToken != null) {
      await write(key: keyRefreshToken, value: refreshToken);
    }
  }

  /// Get auth token
  static Future<String?> getAuthToken() async {
    return read(key: keyAuthToken);
  }

  /// Get refresh token
  static Future<String?> getRefreshToken() async {
    return read(key: keyRefreshToken);
  }

  /// Clear auth tokens
  static Future<void> clearAuthTokens() async {
    await delete(key: keyAuthToken);
    await delete(key: keyRefreshToken);
    await delete(key: keyUserId);
  }

  /// Check if user is authenticated
  static Future<bool> isAuthenticated() async {
    final token = await getAuthToken();
    return token != null && token.isNotEmpty;
  }
}
