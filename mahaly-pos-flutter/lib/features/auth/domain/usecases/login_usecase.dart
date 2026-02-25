/// ==================== Login Use Case ====================
/// Use case for user login.

import 'package:fpdart/fpdart.dart';

import '../../../../core/network/api_result.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<ApiResult<AuthSession>> call({
    required String username,
    required String password,
  }) async {
    // Validate inputs
    if (username.isEmpty) {
      return const Left(
        ValidationFailure(
          code: FailureCodes.validationError,
          context: 'Username is required',
        ),
      );
    }

    if (password.isEmpty) {
      return const Left(
        ValidationFailure(
          code: FailureCodes.validationError,
          context: 'Password is required',
        ),
      );
    }

    // Call repository
    return _repository.login(username: username, password: password);
  }
}
