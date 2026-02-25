/// ==================== Dio Client ====================
/// Configured HTTP client with interceptors for auth, logging, and retry.

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_endpoints.dart';
import '../constants/durations.dart';
import '../security/secure_storage.dart';
import '../logging/logger_service.dart';

class DioClient {
  static Dio? _instance;

  DioClient._();

  static Dio get instance {
    _instance ??= _createDio();
    return _instance!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: AppDurations.connectionTimeout,
        receiveTimeout: AppDurations.receiveTimeout,
        sendTimeout: AppDurations.sendTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    dio.interceptors.addAll([
      _AuthInterceptor(),
      if (kDebugMode) _LoggingInterceptor(),
      _RetryInterceptor(dio),
    ]);

    return dio;
  }

  /// Reset the client (e.g., after logout)
  static void reset() {
    _instance?.close();
    _instance = null;
  }
}

/// Auth interceptor - adds token to requests
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth for login/license endpoints
    final noAuthPaths = [
      ApiEndpoints.login,
      ApiEndpoints.activateLicense,
      ApiEndpoints.validateLicense,
    ];

    if (!noAuthPaths.any((path) => options.path.contains(path))) {
      final token = await SecureStorage.getAuthToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token expired - try refresh
      final refreshed = await _refreshToken();
      if (refreshed) {
        // Retry the request
        final opts = err.requestOptions;
        final token = await SecureStorage.getAuthToken();
        opts.headers['Authorization'] = 'Bearer $token';

        try {
          final response = await DioClient.instance.fetch(opts);
          return handler.resolve(response);
        } catch (e) {
          return handler.next(err);
        }
      }
    }
    handler.next(err);
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken == null) return false;

      final response = await Dio().post(
        '${ApiEndpoints.baseUrl}${ApiEndpoints.refreshToken}',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newToken = response.data['token'] as String?;
        final newRefresh = response.data['refresh_token'] as String?;

        if (newToken != null) {
          await SecureStorage.saveAuthTokens(
            authToken: newToken,
            refreshToken: newRefresh,
          );
          return true;
        }
      }
    } catch (e) {
      AppLogger.error('Token refresh failed', error: e);
    }
    return false;
  }
}

/// Logging interceptor for debug
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.apiRequest(
      method: options.method,
      path: options.path,
      headers: options.headers,
      body: options.data,
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.apiResponse(
      method: response.requestOptions.method,
      path: response.requestOptions.path,
      statusCode: response.statusCode ?? 0,
      body: response.data,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      'API Error: ${err.requestOptions.method} ${err.requestOptions.path}',
      error: err,
    );
    handler.next(err);
  }
}

/// Retry interceptor for failed requests
class _RetryInterceptor extends Interceptor {
  final Dio _dio;
  final int _maxRetries;
  final Duration _retryDelay;

  _RetryInterceptor(this._dio, {int maxRetries = 2, Duration? retryDelay})
    : _maxRetries = maxRetries,
      _retryDelay = retryDelay ?? const Duration(seconds: 1);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only retry on connection errors or 5xx
    final shouldRetry =
        err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        (err.response?.statusCode ?? 0) >= 500;

    if (!shouldRetry) {
      return handler.next(err);
    }

    final retryCount = err.requestOptions.extra['retry_count'] ?? 0;

    if (retryCount < _maxRetries) {
      err.requestOptions.extra['retry_count'] = retryCount + 1;
      await Future.delayed(_retryDelay);

      try {
        final response = await _dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        // Continue to next error handler
      }
    }

    handler.next(err);
  }
}
