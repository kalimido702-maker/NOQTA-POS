/// ==================== Base API Service ====================
/// Abstract base for all API services.

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import 'dio_client.dart';
import 'api_result.dart';
import '../../shared/domain/failures/failures.dart';
import '../logging/logger_service.dart';

abstract class BaseApiService {
  final Dio _dio = DioClient.instance;

  /// Execute a GET request
  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    return _execute(
      () => _dio.get(path, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// Execute a POST request
  Future<ApiResult<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    return _execute(
      () => _dio.post(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// Execute a PUT request
  Future<ApiResult<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    return _execute(
      () => _dio.put(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// Execute a DELETE request
  Future<ApiResult<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    return _execute(
      () => _dio.delete(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// Execute request and handle errors
  Future<ApiResult<T>> _execute<T>(
    Future<Response> Function() request, {
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await request();
      final parsed = parser(response.data);
      return Right(parsed);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e, stackTrace) {
      AppLogger.error('API parsing error', error: e, stackTrace: stackTrace);
      return Left(UnknownFailure(originalError: e));
    }
  }

  /// Convert DioException to Failure
  Failure _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 500;

        // Check for validation errors
        if (statusCode == 422) {
          final errors = e.response?.data['errors'] as Map<String, dynamic>?;
          return ValidationFailure(
            fieldErrors: errors?.map((k, v) => MapEntry(k, v.toString())),
          );
        }

        return ServerFailure.fromStatusCode(statusCode);
      case DioExceptionType.cancel:
        return const UnknownFailure(code: 'request_cancelled');
      case DioExceptionType.unknown:
      case DioExceptionType.badCertificate:
        return UnknownFailure(originalError: e);
    }
  }
}
