/// ==================== API Result ====================
/// Type-safe wrapper for API responses.

import 'package:fpdart/fpdart.dart';
import '../../shared/domain/failures/failures.dart';

/// Type alias for API results using Either
typedef ApiResult<T> = Either<Failure, T>;

/// Extension for easier result handling
extension ApiResultExtension<T> on ApiResult<T> {
  /// Get success value or null
  T? get successOrNull => fold((l) => null, (r) => r);

  /// Get failure or null
  Failure? get failureOrNull => fold((l) => l, (r) => null);

  /// Check if success
  bool get isSuccess => isRight();

  /// Check if failure
  bool get isFailure => isLeft();

  /// Map success to another type
  ApiResult<R> mapSuccess<R>(R Function(T data) mapper) {
    return map(mapper);
  }

  /// Handle both cases with callbacks
  void when({
    required void Function(T data) success,
    required void Function(Failure failure) failure,
  }) {
    fold(failure, success);
  }

  /// Get value or throw if failure
  T getOrThrow() {
    return fold((failure) => throw Exception(failure.code), (data) => data);
  }

  /// Get value or default
  T getOrDefault(T defaultValue) {
    return fold((failure) => defaultValue, (data) => data);
  }
}

/// Future extension for API results
extension FutureApiResultExtension<T> on Future<ApiResult<T>> {
  /// Map success to another type
  Future<ApiResult<R>> thenMap<R>(R Function(T data) mapper) async {
    final result = await this;
    return result.map(mapper);
  }

  /// Handle both cases
  Future<void> thenWhen({
    required void Function(T data) success,
    required void Function(Failure failure) failure,
  }) async {
    final result = await this;
    result.fold(failure, success);
  }
}
