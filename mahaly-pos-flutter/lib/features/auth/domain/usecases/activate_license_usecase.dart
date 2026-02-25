/// ==================== Activate License Use Case ====================
/// Use case for license activation.

import 'package:fpdart/fpdart.dart';

import '../../../../core/network/api_result.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class ActivateLicenseUseCase {
  final AuthRepository _repository;

  ActivateLicenseUseCase(this._repository);

  Future<ApiResult<AuthSession>> call({
    required String licenseKey,
    required String deviceId,
  }) async {
    // Validate inputs
    if (licenseKey.isEmpty) {
      return const Left(
        ValidationFailure(
          code: FailureCodes.validationError,
          context: 'License key is required',
        ),
      );
    }

    if (deviceId.isEmpty) {
      return const Left(
        ValidationFailure(
          code: FailureCodes.validationError,
          context: 'Device ID is required',
        ),
      );
    }

    // Call repository
    return _repository.activateLicense(
      licenseKey: licenseKey,
      deviceId: deviceId,
    );
  }
}
