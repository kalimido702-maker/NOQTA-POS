/// ==================== License Storage ====================
/// Encrypted storage for license data.
/// Uses flutter_secure_storage (AES encryption on device).

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'license_models.dart';

class LicenseStorage {
  static const _licenseKey = 'mahaly_license_data';
  final FlutterSecureStorage _storage;

  LicenseStorage({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          );

  /// Load license data from secure storage
  Future<LicenseData?> loadLicense() async {
    try {
      final jsonString = await _storage.read(key: _licenseKey);
      if (jsonString == null || jsonString.isEmpty) {
        return null;
      }

      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return LicenseData.fromJson(json);
    } catch (e) {
      // Corrupted data or decryption error
      return null;
    }
  }

  /// Save license data to secure storage
  Future<bool> saveLicense(LicenseData data) async {
    try {
      final jsonString = jsonEncode(data.toJson());
      await _storage.write(key: _licenseKey, value: jsonString);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Delete license data
  Future<bool> deleteLicense() async {
    try {
      await _storage.delete(key: _licenseKey);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if license exists
  Future<bool> hasLicense() async {
    try {
      final data = await _storage.read(key: _licenseKey);
      return data != null && data.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
