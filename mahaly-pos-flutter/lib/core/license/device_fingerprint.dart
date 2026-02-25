/// ==================== Device Fingerprint ====================
/// Generates unique device ID for license binding.
/// Matches Electron's generateDeviceId() logic.

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class DeviceFingerprint {
  static const _persistKey = 'mahaly_device_id';
  static const _storage = FlutterSecureStorage();
  static String? _cachedDeviceId;

  /// Get or generate device ID
  /// Like Electron, persists to secure storage to prevent changes
  static Future<String> getDeviceId() async {
    // 1. Return cached ID if available (in-memory)
    if (_cachedDeviceId != null) {
      return _cachedDeviceId!;
    }

    // 2. Try to read persisted ID from secure storage
    try {
      final savedId = await _storage.read(key: _persistKey);
      if (savedId != null && savedId.length > 10) {
        _cachedDeviceId = savedId;
        return _cachedDeviceId!;
      }
    } catch (e) {
      // Ignore read errors
    }

    // 3. Generate new Device ID from hardware
    final rawFingerprint = await _getRawFingerprint();

    // 4. Hash with SHA-256
    final hash = sha256.convert(utf8.encode(rawFingerprint)).toString();

    // 5. Format as XXXXXXXX-XXXXXXXX-XXXXXXXX-XXXXXXXX
    _cachedDeviceId = hash
        .substring(0, 32)
        .toUpperCase()
        .replaceAllMapped(RegExp(r'.{8}'), (m) => '${m.group(0)}-')
        .replaceAll(RegExp(r'-$'), '');

    // 6. Persist for future use
    try {
      await _storage.write(key: _persistKey, value: _cachedDeviceId);
    } catch (e) {
      // Ignore write errors
    }

    return _cachedDeviceId!;
  }

  /// Get raw hardware fingerprint based on platform
  static Future<String> _getRawFingerprint() async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isMacOS) {
      final info = await deviceInfo.macOsInfo;
      // Use systemGUID (equivalent to Hardware UUID in Electron)
      return info.systemGUID ?? '${info.model}-${info.hostName}-${info.arch}';
    } else if (Platform.isWindows) {
      final info = await deviceInfo.windowsInfo;
      // Use deviceId (equivalent to BIOS/Board serial in Electron)
      return info.deviceId;
    } else if (Platform.isLinux) {
      final info = await deviceInfo.linuxInfo;
      return info.machineId ?? '${info.name}-${info.id}';
    } else if (Platform.isAndroid) {
      final info = await deviceInfo.androidInfo;
      // Android ID is unique per app installation
      return info.id;
    } else if (Platform.isIOS) {
      final info = await deviceInfo.iosInfo;
      return info.identifierForVendor ?? '${info.model}-${info.name}';
    }

    // Fallback
    return 'unknown-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Clear cached device ID (for testing)
  static Future<void> clearCache() async {
    _cachedDeviceId = null;
    await _storage.delete(key: _persistKey);
  }
}
