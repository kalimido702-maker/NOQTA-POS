/// ==================== License Repository Implementation ====================

import 'package:fpdart/fpdart.dart';

import '../../../../core/license/device_fingerprint.dart';
import '../../../../core/network/api_result.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../../domain/entities/license.dart';
import '../../domain/repositories/license_repository.dart';
import '../datasources/license_local_datasource.dart';
import '../datasources/license_remote_datasource.dart';

class LicenseRepositoryImpl implements LicenseRepository {
  final LicenseLocalDataSource _localDataSource;
  final LicenseRemoteDataSource _remoteDataSource;

  LicenseRepositoryImpl({
    required LicenseLocalDataSource localDataSource,
    required LicenseRemoteDataSource remoteDataSource,
  }) : _localDataSource = localDataSource,
       _remoteDataSource = remoteDataSource;

  @override
  Future<ApiResult<License>> verifyLicense() async {
    // 1. Load local license
    final localLicense = await _localDataSource.getLicense();
    if (localLicense == null) {
      return Left(AuthFailure.licenseNotFound());
    }

    // 2. Check Device ID
    final currentDeviceId = await DeviceFingerprint.getDeviceId();
    if (localLicense.deviceId != currentDeviceId) {
      return Left(AuthFailure.licenseDeviceMismatch());
    }

    // 3. Check expiry date
    if (localLicense.expiryDate != null) {
      if (DateTime.now().isAfter(localLicense.expiryDate!)) {
        return Left(AuthFailure.licenseExpired());
      }
    }

    // 4. Verify online (refresh syncToken)
    try {
      final serverResult = await _remoteDataSource.verifyLicense(
        localLicense.licenseKey,
        currentDeviceId,
      );

      if (serverResult.success && serverResult.valid == false) {
        // License rejected by server - delete local
        await _localDataSource.deleteLicense();
        return Left(AuthFailure.invalidLicense(serverResult.message));
      }

      if (serverResult.success && serverResult.valid) {
        // Update license with fresh data from server
        final updatedLicense = localLicense.copyWith(
          lastOnlineCheck: DateTime.now(),
          serverValidated: true,
          syncToken: serverResult.syncToken ?? localLicense.syncToken,
          clientId: serverResult.clientId ?? localLicense.clientId,
          branchId: serverResult.branchId ?? localLicense.branchId,
          merchantName: serverResult.merchantName ?? localLicense.merchantName,
          syncInterval: serverResult.syncInterval ?? localLicense.syncInterval,
          enableSync: serverResult.enableSync ?? localLicense.enableSync,
          enableOfflineMode:
              serverResult.enableOfflineMode ?? localLicense.enableOfflineMode,
          autoUpdate: serverResult.autoUpdate ?? localLicense.autoUpdate,
          features: serverResult.features ?? localLicense.features,
        );
        await _localDataSource.saveLicense(updatedLicense);
        return Right(updatedLicense);
      }
    } catch (e) {
      // Network error - continue with local data (offline mode)
    }

    // Return valid with local data
    return Right(localLicense);
  }

  @override
  Future<ApiResult<License>> activateLicense({
    required String licenseKey,
    String? customerName,
  }) async {
    // 1. Validate format (16 chars)
    final cleanKey = licenseKey
        .replaceAll(RegExp(r'[^A-Z0-9]'), '')
        .toUpperCase();
    if (cleanKey.length != 16) {
      return Left(AuthFailure.invalidLicenseFormat());
    }

    // 2. Check for existing license
    final existingLicense = await _localDataSource.getLicense();
    final currentDeviceId = await DeviceFingerprint.getDeviceId();
    if (existingLicense != null &&
        existingLicense.deviceId == currentDeviceId) {
      return Left(AuthFailure.licenseAlreadyActivated());
    }

    // 3. Activate on server
    try {
      final serverResult = await _remoteDataSource.activateLicense(
        cleanKey,
        currentDeviceId,
        customerName,
      );

      if (!serverResult.success) {
        if (serverResult.isAlreadyActivated) {
          return Left(
            AuthFailure.licenseActivatedOnOther(serverResult.activatedDeviceId),
          );
        }
        return Left(AuthFailure.invalidLicense(serverResult.message));
      }

      // 4. Save license locally
      final license = License(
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

      if (await _localDataSource.saveLicense(license)) {
        return Right(license);
      } else {
        return const Left(UnknownFailure(code: 'SAVE_FAILED'));
      }
    } catch (e) {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<ApiResult<void>> deactivateLicense(String confirmationCode) async {
    // Confirmation code format: RESET-YYYYMMDD
    final expectedCode =
        'RESET-${DateTime.now().toIso8601String().substring(0, 10).replaceAll('-', '')}';

    if (confirmationCode != expectedCode) {
      return Left(AuthFailure.invalidConfirmationCode());
    }

    final license = await _localDataSource.getLicense();
    if (license != null) {
      try {
        await _remoteDataSource.deactivateLicense(
          license.licenseKey,
          license.deviceId,
        );
      } catch (e) {
        // Continue even if server fails
      }
    }

    if (await _localDataSource.deleteLicense()) {
      return const Right(null);
    } else {
      return const Left(UnknownFailure(code: 'DELETE_FAILED'));
    }
  }

  @override
  Future<String> getDeviceId() {
    return DeviceFingerprint.getDeviceId();
  }

  @override
  Future<Map<String, dynamic>?> getSyncCredentials() async {
    final license = await _localDataSource.getLicense();
    if (license == null || license.syncToken == null) {
      return null;
    }

    return {
      'clientId': license.clientId,
      'branchId': license.branchId,
      'syncToken': license.syncToken,
      'merchantName': license.merchantName,
    };
  }
}
