/// ==================== Verify License UseCase ====================

import '../../../../core/network/api_result.dart';
import '../entities/license.dart';
import '../repositories/license_repository.dart';

class VerifyLicenseUseCase {
  final LicenseRepository _repository;

  VerifyLicenseUseCase(this._repository);

  Future<ApiResult<License>> call() {
    return _repository.verifyLicense();
  }
}
