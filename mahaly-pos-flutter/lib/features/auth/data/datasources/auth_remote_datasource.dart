/// ==================== Auth Remote Data Source ====================
/// Remote data source for authentication API calls.

import 'package:dio/dio.dart';

import '../../../../core/network/base_api_service.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResult<AuthResponseModel>> login({
    required String username,
    required String password,
  });

  Future<ApiResult<AuthResponseModel>> activateLicense({
    required String licenseKey,
    required String deviceId,
  });

  Future<ApiResult<bool>> validateLicense();

  Future<ApiResult<AuthResponseModel>> refreshToken(String refreshToken);
}

class AuthRemoteDataSourceImpl extends BaseApiService
    implements AuthRemoteDataSource {
  @override
  Future<ApiResult<AuthResponseModel>> login({
    required String username,
    required String password,
  }) {
    return post(
      ApiEndpoints.login,
      data: {'username': username, 'password': password},
      parser: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<AuthResponseModel>> activateLicense({
    required String licenseKey,
    required String deviceId,
  }) {
    return post(
      ApiEndpoints.activateLicense,
      data: {'license_key': licenseKey, 'device_id': deviceId},
      parser: (data) => AuthResponseModel.fromJson(data),
    );
  }

  @override
  Future<ApiResult<bool>> validateLicense() {
    return get(
      ApiEndpoints.validateLicense,
      parser: (data) => data['valid'] as bool,
    );
  }

  @override
  Future<ApiResult<AuthResponseModel>> refreshToken(String refreshToken) {
    return post(
      ApiEndpoints.refreshToken,
      data: {'refresh_token': refreshToken},
      parser: (data) => AuthResponseModel.fromJson(data),
    );
  }
}
