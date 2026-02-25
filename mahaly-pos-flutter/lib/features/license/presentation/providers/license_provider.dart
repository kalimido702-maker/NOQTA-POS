/// ==================== License Providers ====================
/// Riverpod providers for license feature.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/license/device_fingerprint.dart';
import '../../../../core/network/api_result.dart';
import '../../domain/entities/license.dart';
import '../../domain/repositories/license_repository.dart';
import '../../data/datasources/license_local_datasource.dart';
import '../../data/datasources/license_remote_datasource.dart';
import '../../data/repositories/license_repository_impl.dart';

// ==================== DataSource Providers ====================

final licenseLocalDataSourceProvider = Provider<LicenseLocalDataSource>((ref) {
  return LicenseLocalDataSourceImpl();
});

final licenseRemoteDataSourceProvider = Provider<LicenseRemoteDataSource>((
  ref,
) {
  return LicenseRemoteDataSourceImpl();
});

// ==================== Repository Provider ====================

final licenseRepositoryProvider = Provider<LicenseRepository>((ref) {
  return LicenseRepositoryImpl(
    localDataSource: ref.watch(licenseLocalDataSourceProvider),
    remoteDataSource: ref.watch(licenseRemoteDataSourceProvider),
  );
});

// ==================== State Providers ====================

/// Current license status
final licenseStatusProvider = FutureProvider<ApiResult<License>>((ref) async {
  final repository = ref.watch(licenseRepositoryProvider);
  return repository.verifyLicense();
});

/// Device ID
final deviceIdProvider = FutureProvider<String>((ref) async {
  return DeviceFingerprint.getDeviceId();
});

/// Sync credentials for API calls
final syncCredentialsProvider = FutureProvider<Map<String, dynamic>?>((
  ref,
) async {
  final repository = ref.watch(licenseRepositoryProvider);
  return repository.getSyncCredentials();
});

// ==================== Notifier ====================

class LicenseNotifier extends StateNotifier<AsyncValue<License?>> {
  final LicenseRepository _repository;
  final Ref _ref;

  LicenseNotifier(this._repository, this._ref)
    : super(const AsyncValue.data(null));

  Future<ApiResult<License>> activate({
    required String licenseKey,
    String? customerName,
  }) async {
    state = const AsyncValue.loading();

    final result = await _repository.activateLicense(
      licenseKey: licenseKey,
      customerName: customerName,
    );

    result.fold(
      (failure) => state = const AsyncValue.data(null),
      (license) => state = AsyncValue.data(license),
    );

    // Invalidate license status to trigger refresh
    _ref.invalidate(licenseStatusProvider);

    return result;
  }

  Future<ApiResult<void>> deactivate(String confirmationCode) async {
    state = const AsyncValue.loading();

    final result = await _repository.deactivateLicense(confirmationCode);

    state = const AsyncValue.data(null);
    _ref.invalidate(licenseStatusProvider);

    return result;
  }
}

final licenseNotifierProvider =
    StateNotifierProvider<LicenseNotifier, AsyncValue<License?>>((ref) {
      return LicenseNotifier(ref.watch(licenseRepositoryProvider), ref);
    });
