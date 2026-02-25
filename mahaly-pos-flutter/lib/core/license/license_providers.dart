/// ==================== License Providers ====================
/// Riverpod providers for license management.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'device_fingerprint.dart';
import 'license_models.dart';
import 'license_service.dart';
import 'license_storage.dart';

// ==================== Service Providers ====================

final licenseStorageProvider = Provider<LicenseStorage>((ref) {
  return LicenseStorage();
});

final licenseServiceProvider = Provider<LicenseService>((ref) {
  return LicenseService(storage: ref.watch(licenseStorageProvider));
});

// ==================== State Providers ====================

/// Current license status
final licenseStatusProvider = FutureProvider<LicenseResult>((ref) async {
  final service = ref.watch(licenseServiceProvider);
  return service.verifyLicense();
});

/// Device ID
final deviceIdProvider = FutureProvider<String>((ref) async {
  return DeviceFingerprint.getDeviceId();
});

/// Sync credentials for API calls
final syncCredentialsProvider = FutureProvider<Map<String, dynamic>?>((
  ref,
) async {
  final service = ref.watch(licenseServiceProvider);
  return service.getSyncCredentials();
});

// ==================== Actions ====================

/// License activation notifier
class LicenseActivationNotifier
    extends StateNotifier<AsyncValue<LicenseResult?>> {
  final LicenseService _service;
  final Ref _ref;

  LicenseActivationNotifier(this._service, this._ref)
    : super(const AsyncValue.data(null));

  Future<LicenseResult> activate({
    required String licenseKey,
    String? customerName,
  }) async {
    state = const AsyncValue.loading();

    final result = await _service.activateLicense(
      licenseKey: licenseKey,
      customerName: customerName,
    );

    state = AsyncValue.data(result);

    // Invalidate license status to trigger refresh
    _ref.invalidate(licenseStatusProvider);

    return result;
  }

  Future<LicenseResult> deactivate(String confirmationCode) async {
    state = const AsyncValue.loading();

    final result = await _service.deactivateLicense(confirmationCode);
    state = AsyncValue.data(result);

    // Invalidate license status
    _ref.invalidate(licenseStatusProvider);

    return result;
  }
}

final licenseActivationProvider =
    StateNotifierProvider<
      LicenseActivationNotifier,
      AsyncValue<LicenseResult?>
    >((ref) {
      return LicenseActivationNotifier(ref.watch(licenseServiceProvider), ref);
    });
