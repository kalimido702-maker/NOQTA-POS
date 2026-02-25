/// ==================== Activate License UseCase ====================

import '../../../../core/network/api_result.dart';
import '../entities/license.dart';
import '../repositories/license_repository.dart';

class ActivateLicenseUseCase {
  final LicenseRepository _repository;

  ActivateLicenseUseCase(this._repository);

  Future<ApiResult<License>> call({
    required String licenseKey,
    String? customerName,
  }) {
    return _repository.activateLicense(
      licenseKey: licenseKey,
      customerName: customerName,
    );
  }
}
