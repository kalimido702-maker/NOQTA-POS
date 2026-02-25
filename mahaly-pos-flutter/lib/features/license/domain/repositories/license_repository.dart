/// ==================== License Repository ====================
/// Domain interface for license operations.

import '../../../../core/network/api_result.dart';
import '../entities/license.dart';

abstract class LicenseRepository {
  /// Verify current license
  Future<ApiResult<License>> verifyLicense();

  /// Activate license with key
  Future<ApiResult<License>> activateLicense({
    required String licenseKey,
    String? customerName,
  });

  /// Deactivate license (for transfer)
  Future<ApiResult<void>> deactivateLicense(String confirmationCode);

  /// Get current device ID
  Future<String> getDeviceId();

  /// Get sync credentials
  Future<Map<String, dynamic>?> getSyncCredentials();
}
