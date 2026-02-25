/// ==================== License Local DataSource ====================
/// Handles local storage of license data (encrypted).

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/entities/license.dart';

abstract class LicenseLocalDataSource {
  Future<License?> getLicense();
  Future<bool> saveLicense(License license);
  Future<bool> deleteLicense();
  Future<bool> hasLicense();
}

class LicenseLocalDataSourceImpl implements LicenseLocalDataSource {
  static const _licenseKey = 'mahaly_license_data';
  final FlutterSecureStorage _storage;

  LicenseLocalDataSourceImpl({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          );

  @override
  Future<License?> getLicense() async {
    try {
      final jsonString = await _storage.read(key: _licenseKey);
      if (jsonString == null || jsonString.isEmpty) {
        return null;
      }

      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return License.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> saveLicense(License license) async {
    try {
      final jsonString = jsonEncode(license.toJson());
      await _storage.write(key: _licenseKey, value: jsonString);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> deleteLicense() async {
    try {
      await _storage.delete(key: _licenseKey);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> hasLicense() async {
    try {
      final data = await _storage.read(key: _licenseKey);
      return data != null && data.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
