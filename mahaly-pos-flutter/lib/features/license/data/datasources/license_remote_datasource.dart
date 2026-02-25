/// ==================== License Remote DataSource ====================
/// Handles API calls to license server.

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// License Server URL
const _licenseServerUrl = 'https://pos.api.zimflo.com/api/license';

/// Server response for license operations
class LicenseServerResponse {
  final bool success;
  final String message;
  final bool valid;
  final String? deviceId;
  final String? expiryDate;
  final String? customerName;
  final bool isAlreadyActivated;
  final String? activatedDeviceId;
  // Sync credentials
  final String? clientId;
  final String? branchId;
  final String? syncToken;
  final String? merchantName;
  // Sync settings
  final int? syncInterval;
  final bool? enableSync;
  final bool? enableOfflineMode;
  final bool? autoUpdate;
  // Features
  final List<String>? features;

  LicenseServerResponse({
    required this.success,
    required this.message,
    this.valid = false,
    this.deviceId,
    this.expiryDate,
    this.customerName,
    this.isAlreadyActivated = false,
    this.activatedDeviceId,
    this.clientId,
    this.branchId,
    this.syncToken,
    this.merchantName,
    this.syncInterval,
    this.enableSync,
    this.enableOfflineMode,
    this.autoUpdate,
    this.features,
  });

  factory LicenseServerResponse.fromJson(Map<String, dynamic> json) {
    return LicenseServerResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      valid: json['valid'] as bool? ?? false,
      deviceId: json['deviceId'] as String?,
      expiryDate: json['expiryDate'] as String?,
      customerName: json['customerName'] as String?,
      isAlreadyActivated: json['isAlreadyActivated'] as bool? ?? false,
      activatedDeviceId: json['activatedDeviceId'] as String?,
      clientId: json['clientId'] as String?,
      branchId: json['branchId'] as String?,
      syncToken: json['syncToken'] as String?,
      merchantName: json['merchantName'] as String?,
      syncInterval: json['syncInterval'] as int?,
      enableSync: json['enableSync'] == 1,
      enableOfflineMode: json['enableOfflineMode'] == 1,
      autoUpdate: json['autoUpdate'] == 1,
      features: (json['features'] as List<dynamic>?)?.cast<String>(),
    );
  }
}

abstract class LicenseRemoteDataSource {
  Future<LicenseServerResponse> verifyLicense(
    String licenseKey,
    String deviceId,
  );
  Future<LicenseServerResponse> activateLicense(
    String licenseKey,
    String deviceId,
    String? customerName,
  );
  Future<void> deactivateLicense(String licenseKey, String deviceId);
}

class LicenseRemoteDataSourceImpl implements LicenseRemoteDataSource {
  final Dio _dio;

  LicenseRemoteDataSourceImpl({Dio? dio}) : _dio = dio ?? Dio();

  @override
  Future<LicenseServerResponse> verifyLicense(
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

      return LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    } catch (e) {
      return LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    }
  }

  @override
  Future<LicenseServerResponse> activateLicense(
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

      return LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    } on DioException catch (e) {
      if (e.response?.data != null) {
        return LicenseServerResponse.fromJson(
          e.response!.data as Map<String, dynamic>,
        );
      }
      return LicenseServerResponse(
        success: false,
        message: 'فشل الاتصال بالسيرفر',
      );
    }
  }

  @override
  Future<void> deactivateLicense(String licenseKey, String deviceId) async {
    await _dio.post(
      '$_licenseServerUrl/deactivate',
      data: {'licenseKey': licenseKey, 'deviceId': deviceId},
    );
  }
}
