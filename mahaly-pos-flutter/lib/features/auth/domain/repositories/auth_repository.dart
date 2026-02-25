/// ==================== Auth Repository Interface ====================
/// Domain layer repository interface for authentication.

import 'package:fpdart/fpdart.dart';

import '../../../../shared/domain/failures/failures.dart';
import '../../../../core/network/api_result.dart';
import '../entities/auth_user.dart';

abstract class AuthRepository {
  /// Login with username and password
  Future<ApiResult<AuthSession>> login({
    required String username,
    required String password,
  });

  /// Activate license key
  Future<ApiResult<AuthSession>> activateLicense({
    required String licenseKey,
    required String deviceId,
  });

  /// Validate current license
  Future<ApiResult<bool>> validateLicense();

  /// Refresh access token
  Future<ApiResult<AuthSession>> refreshToken(String refreshToken);

  /// Logout
  Future<ApiResult<void>> logout();

  /// Get current session from local storage
  Future<ApiResult<AuthSession?>> getCurrentSession();

  /// Check if user is logged in
  Future<bool> isLoggedIn();
}
