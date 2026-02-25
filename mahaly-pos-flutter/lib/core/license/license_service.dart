/// ==================== License Service ====================
/// Main license logic matching Electron's licenseManager.ts

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'device_fingerprint.dart';
import 'license_models.dart';
import 'license_storage.dart';

/// License Server URL - same as Electron
const _licenseServerUrl = 'https://pos.api.zimflo.com/api/license';

class LicenseService {
  final LicenseStorage _storage;
  final Dio _dio;

  LicenseService({LicenseStorage? storage, Dio? dio})
    : _storage = storage ?? LicenseStorage(),
      _dio = dio ?? Dio();

  /// Verify license - checks local then server
  /// Matches Electron's verifyLicense()
  Future<LicenseResult> verifyLicense() async {
    // 1. Load local license
    final licenseData = await _storage.loadLicense();
    if (licenseData == null) {
      return const LicenseResult.invalid(
        message: 'لم يتم العثور على ترخيص. يرجى تفعيل التطبيق.',
        code: 'NO_LICENSE',
      );
    }

    // 2. Check Device ID
    final currentDeviceId = await DeviceFingerprint.getDeviceId();
    if (licenseData.deviceId != currentDeviceId) {
      return const LicenseResult.invalid(
        message: 'هذا الترخيص مسجل على جهاز آخر. يرجى التواصل مع الدعم الفني.',
        code: 'DEVICE_MISMATCH',
      );
    }

    // 3. Check expiry date
    if (licenseData.expiryDate != null) {
      if (DateTime.now().isAfter(licenseData.expiryDate!)) {
        return LicenseResult.invalid(
          message: 'انتهت صلاحية الترخيص. يرجى تجديد الاشتراك.',
          code: 'LICENSE_EXPIRED',
        );
      }
    }

    // 4. Verify online (refresh syncToken)
    try {
      final serverResult = await _verifyOnline(
        licenseData.licenseKey,
        currentDeviceId,
      );

      if (serverResult.success && serverResult.valid == false) {
        // License rejected by server - delete local
        await _storage.deleteLicense();
        return LicenseResult.invalid(
          message: serverResult.message,
          code: 'SERVER_REJECTED',
        );
      }

      if (serverResult.success && serverResult.valid) {
        // Update license with fresh data from server
        final updatedData = licenseData.copyWith(
          lastOnlineCheck: DateTime.now(),
          serverValidated: true,
          syncToken: serverResult.syncToken ?? licenseData.syncToken,
          clientId: serverResult.clientId ?? licenseData.clientId,
          branchId: serverResult.branchId ?? licenseData.branchId,
          merchantName: serverResult.merchantName ?? licenseData.merchantName,
          syncInterval: serverResult.syncInterval ?? licenseData.syncInterval,
          enableSync: serverResult.enableSync ?? licenseData.enableSync,
          enableOfflineMode:
              serverResult.enableOfflineMode ?? licenseData.enableOfflineMode,
          autoUpdate: serverResult.autoUpdate ?? licenseData.autoUpdate,
          features: serverResult.features ?? licenseData.features,
        );
        await _storage.saveLicense(updatedData);
        return LicenseResult.valid(data: updatedData);
      }
    } catch (e) {
      // Network error - continue with local data (offline mode)
    }

    // Return valid with local data
    return LicenseResult.valid(data: licenseData);
  }

  /// Activate license
  /// Matches Electron's activateLicense()
  Future<LicenseResult> activateLicense({
    required String licenseKey,
    String? customerName,
  }) async {
    // 1. Validate format (16 chars)
    final cleanKey = licenseKey
        .replaceAll(RegExp(r'[^A-Z0-9]'), '')
        .toUpperCase();
    if (cleanKey.length != 16) {
      return const LicenseResult.invalid(
        message: 'مفتاح الترخيص غير صالح. يجب أن يكون 16 حرف.',
        code: 'INVALID_FORMAT',
      );
    }

    // 2. Check for existing license
    final existingLicense = await _storage.loadLicense();
    final currentDeviceId = await DeviceFingerprint.getDeviceId();
    if (existingLicense != null &&
        existingLicense.deviceId == currentDeviceId) {
      return const LicenseResult.invalid(
        message: 'التطبيق مفعّل بالفعل على هذا الجهاز.',
        code: 'ALREADY_ACTIVATED',
      );
    }

    // 3. Activate on server
    try {
      final serverResult = await _activateOnline(
        cleanKey,
        currentDeviceId,
        customerName,
      );

      if (!serverResult.success) {
        if (serverResult.isAlreadyActivated) {
          return LicenseResult.invalid(
            message:
                'هذا المفتاح مُفعّل بالفعل على جهاز آخر!\n\n'
                'معرّف الجهاز المُفعّل: ${serverResult.activatedDeviceId?.substring(0, 15) ?? "غير معروف"}...\n\n'
                'للنقل إلى هذا الجهاز، تواصل مع الدعم الفني.',
            code: 'ALREADY_ACTIVATED_OTHER',
          );
        }
        return LicenseResult.invalid(
          message: serverResult.message,
          code: 'ACTIVATION_FAILED',
        );
      }

      // 4. Save license locally
      final licenseData = LicenseData(
        licenseKey: cleanKey,
        deviceId: currentDeviceId,
        activationDate: DateTime.now(),
        expiryDate: serverResult.expiryDate != null
            ? DateTime.parse(serverResult.expiryDate!)
            : null,
        customerName: serverResult.customerName ?? customerName,
        clientId: serverResult.clientId,
        branchId: serverResult.branchId,
        syncToken: serverResult.syncToken,
        merchantName: serverResult.merchantName,
        syncInterval: serverResult.syncInterval ?? 300000,
        enableSync: serverResult.enableSync ?? true,
        enableOfflineMode: serverResult.enableOfflineMode ?? false,
        autoUpdate: serverResult.autoUpdate ?? true,
        features: serverResult.features,
        lastOnlineCheck: DateTime.now(),
        serverValidated: true,
      );

      if (await _storage.saveLicense(licenseData)) {
        return LicenseResult.valid(
          data: licenseData,
          message: 'تم تفعيل الترخيص بنجاح! 🎉',
        );
      } else {
        return const LicenseResult.invalid(
          message: 'حدث خطأ أثناء حفظ الترخيص.',
          code: 'SAVE_FAILED',
        );
      }
    } catch (e) {
      return LicenseResult.invalid(
        message: 'فشل الاتصال بالسيرفر. تأكد من اتصال الإنترنت.\n$e',
        code: 'NETWORK_ERROR',
      );
    }
  }

  /// Deactivate license (for transfer)
  Future<LicenseResult> deactivateLicense(String confirmationCode) async {
    // Confirmation code format: RESET-YYYYMMDD
    final expectedCode =
        'RESET-${DateTime.now().toIso8601String().substring(0, 10).replaceAll('-', '')}';

    if (confirmationCode != expectedCode) {
      return const LicenseResult.invalid(
        message: 'كود التأكيد غير صحيح.',
        code: 'INVALID_CODE',
      );
    }

    final licenseData = await _storage.loadLicense();
    if (licenseData != null) {
      // Try to deactivate on server
      try {
        await _deactivateOnline(licenseData.licenseKey, licenseData.deviceId);
      } catch (e) {
        // Continue even if server fails
      }
    }

    if (await _storage.deleteLicense()) {
      return const LicenseResult.invalid(
        message: 'تم إلغاء تفعيل الترخيص. يمكنك الآن تفعيله على جهاز آخر.',
        code: 'DEACTIVATED',
      );
    } else {
      return const LicenseResult.invalid(
        message: 'حدث خطأ أثناء إلغاء التفعيل.',
        code: 'DELETE_FAILED',
      );
    }
  }

  /// Get current license data (if valid)
  Future<LicenseData?> getLicenseData() async {
    return _storage.loadLicense();
  }

  /// Get sync credentials for API calls
  Future<Map<String, dynamic>?> getSyncCredentials() async {
    final licenseData = await _storage.loadLicense();
    if (licenseData == null || licenseData.syncToken == null) {
      return null;
    }

    return {
      'clientId': licenseData.clientId,
      'branchId': licenseData.branchId,
      'syncToken': licenseData.syncToken,
      'merchantName': licenseData.merchantName,
    };
  }

  // ==================== Private API Methods ====================

  Future<LicenseServerResponse> _verifyOnline(
    String licenseKey,
    String deviceId,
  ) async {
    final packageInfo = await PackageInfo.fromPlatform();

    try {
      final response = await _dio.post(
        '$_licenseServerUrl/verify',
        data: {
          'licenseKey': licenseKey,
          'deviceId': deviceId,
          'appVersion': packageInfo.version,
          'platform': Platform.operatingSystem,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        return LicenseServerResponse.fromJson(
          response.data as Map<String, dynamic>,
        );
      }

      return const LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    } catch (e) {
      return const LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    }
  }

  Future<LicenseServerResponse> _activateOnline(
    String licenseKey,
    String deviceId,
    String? customerName,
  ) async {
    final packageInfo = await PackageInfo.fromPlatform();

    try {
      final response = await _dio.post(
        '$_licenseServerUrl/activate',
        data: {
          'licenseKey': licenseKey,
          'deviceId': deviceId,
          'customerName': customerName,
          'appVersion': packageInfo.version,
          'platform': Platform.operatingSystem,
          'hostname': Platform.localHostname,
        },
      );

      if (response.data != null) {
        return LicenseServerResponse.fromJson(
          response.data as Map<String, dynamic>,
        );
      }

      return const LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    } on DioException catch (e) {
      if (e.response?.data != null) {
        return LicenseServerResponse.fromJson(
          e.response!.data as Map<String, dynamic>,
        );
      }
      return const LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    }
  }

  Future<void> _deactivateOnline(String licenseKey, String deviceId) async {
    await _dio.post(
      '$_licenseServerUrl/deactivate',
      data: {'licenseKey': licenseKey, 'deviceId': deviceId},
    );
  }
}
