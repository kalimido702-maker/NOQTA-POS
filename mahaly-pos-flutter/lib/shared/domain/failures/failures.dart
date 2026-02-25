/// ==================== Failures ====================
/// Domain-level failure classes for error handling.
/// Use with fpdart Either for clean error handling.
///
/// NOTE: Error messages are defined as constants here for simplicity.
/// In production, these should be localized using AppLocalizations.
/// The UI layer should translate error codes to localized messages.

import 'package:equatable/equatable.dart';

/// Error codes for localization lookup
class FailureCodes {
  FailureCodes._();

  // Server errors
  static const String badRequest = 'error.bad_request';
  static const String unauthorized = 'error.unauthorized';
  static const String forbidden = 'error.forbidden';
  static const String notFound = 'error.not_found';
  static const String serverError = 'error.server_error';
  static const String unknown = 'error.unknown';

  // Network errors
  static const String noInternet = 'error.no_internet';
  static const String timeout = 'error.timeout';

  // Auth errors
  static const String invalidCredentials = 'error.invalid_credentials';
  static const String sessionExpired = 'error.session_expired';
  static const String invalidLicense = 'error.invalid_license';

  // Sync errors
  static const String syncConflict = 'error.sync_conflict';

  // Print errors
  static const String noPrinter = 'error.no_printer';
  static const String printerConnectionFailed =
      'error.printer_connection_failed';

  // Validation errors
  static const String validationError = 'error.validation';

  // Cache errors
  static const String cacheError = 'error.cache';

  // Permission errors
  static const String permissionDenied = 'error.permission_denied';
}

/// Base failure class
abstract class Failure extends Equatable {
  /// Error code for localization lookup
  final String code;

  /// Optional additional context
  final String? context;

  /// Original error for debugging
  final dynamic originalError;

  const Failure({required this.code, this.context, this.originalError});

  /// Get user-friendly error message
  String get message => context ?? code;

  @override
  List<Object?> get props => [code, context];
}

/// Server/API failures
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({
    required super.code,
    super.context,
    super.originalError,
    this.statusCode,
  });

  factory ServerFailure.fromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return const ServerFailure(
          code: FailureCodes.badRequest,
          statusCode: 400,
        );
      case 401:
        return const ServerFailure(
          code: FailureCodes.unauthorized,
          statusCode: 401,
        );
      case 403:
        return const ServerFailure(
          code: FailureCodes.forbidden,
          statusCode: 403,
        );
      case 404:
        return const ServerFailure(
          code: FailureCodes.notFound,
          statusCode: 404,
        );
      case 500:
        return const ServerFailure(
          code: FailureCodes.serverError,
          statusCode: 500,
        );
      default:
        return ServerFailure(
          code: FailureCodes.unknown,
          context: 'Status: $statusCode',
          statusCode: statusCode,
        );
    }
  }
}

/// Network/Connection failures
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.code = FailureCodes.noInternet,
    super.context,
    super.originalError,
  });
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.code = FailureCodes.timeout,
    super.context,
    super.originalError,
  });
}

/// Cache/Database failures
class CacheFailure extends Failure {
  const CacheFailure({
    super.code = FailureCodes.cacheError,
    super.context,
    super.originalError,
  });
}

/// Validation failures
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure({
    super.code = FailureCodes.validationError,
    super.context,
    this.fieldErrors,
    super.originalError,
  });
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure({required super.code, super.context, super.originalError});

  factory AuthFailure.invalidCredentials() {
    return const AuthFailure(code: FailureCodes.invalidCredentials);
  }

  factory AuthFailure.sessionExpired() {
    return const AuthFailure(code: FailureCodes.sessionExpired);
  }

  factory AuthFailure.invalidLicense([String? message]) {
    return AuthFailure(code: FailureCodes.invalidLicense, context: message);
  }

  factory AuthFailure.licenseNotFound() {
    return const AuthFailure(code: 'license.not_found');
  }

  factory AuthFailure.licenseDeviceMismatch() {
    return const AuthFailure(code: 'license.device_mismatch');
  }

  factory AuthFailure.licenseExpired() {
    return const AuthFailure(code: 'license.expired');
  }

  factory AuthFailure.licenseAlreadyActivated() {
    return const AuthFailure(code: 'license.already_activated');
  }

  factory AuthFailure.licenseActivatedOnOther(String? otherDeviceId) {
    return AuthFailure(
      code: 'license.activated_on_other',
      context: otherDeviceId,
    );
  }

  factory AuthFailure.invalidLicenseFormat() {
    return const AuthFailure(code: 'license.invalid_format');
  }

  factory AuthFailure.invalidConfirmationCode() {
    return const AuthFailure(code: 'license.invalid_code');
  }

  /// Get localized message
  @override
  String get message {
    switch (code) {
      case FailureCodes.invalidCredentials:
        return 'اسم المستخدم أو كلمة المرور غير صحيحة';
      case FailureCodes.sessionExpired:
        return 'انتهت صلاحية الجلسة';
      case FailureCodes.invalidLicense:
        return context ?? 'مفتاح الترخيص غير صالح';
      case 'license.not_found':
        return 'لم يتم العثور على ترخيص. يرجى تفعيل التطبيق.';
      case 'license.device_mismatch':
        return 'هذا الترخيص مسجل على جهاز آخر.';
      case 'license.expired':
        return 'انتهت صلاحية الترخيص.';
      case 'license.already_activated':
        return 'التطبيق مفعّل بالفعل.';
      case 'license.activated_on_other':
        return 'المفتاح مُفعّل على جهاز آخر.';
      case 'license.invalid_format':
        return 'صيغة المفتاح غير صالحة.';
      case 'license.invalid_code':
        return 'كود التأكيد غير صحيح.';
      default:
        return context ?? 'خطأ في المصادقة';
    }
  }
}

/// Permission failures
class PermissionFailure extends Failure {
  const PermissionFailure({
    super.code = FailureCodes.permissionDenied,
    super.context,
    super.originalError,
  });
}

/// Sync failures
class SyncFailure extends Failure {
  final String? conflictDetails;

  const SyncFailure({
    required super.code,
    super.context,
    this.conflictDetails,
    super.originalError,
  });

  factory SyncFailure.conflict(String details) {
    return SyncFailure(
      code: FailureCodes.syncConflict,
      conflictDetails: details,
    );
  }
}

/// Print failures
class PrintFailure extends Failure {
  const PrintFailure({required super.code, super.context, super.originalError});

  factory PrintFailure.noPrinter() {
    return const PrintFailure(code: FailureCodes.noPrinter);
  }

  factory PrintFailure.connectionFailed() {
    return const PrintFailure(code: FailureCodes.printerConnectionFailed);
  }
}

/// Unknown/Unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.code = FailureCodes.unknown,
    super.context,
    super.originalError,
  });
}
