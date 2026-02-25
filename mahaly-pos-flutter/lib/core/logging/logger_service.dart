/// ==================== Logger Service ====================
/// Centralized logging for the entire application.
/// NEVER use print() or debugPrint() directly.

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Log levels
enum LogLevel { debug, info, warning, error }

/// Application logger
class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    level: kDebugMode ? Level.debug : Level.info,
  );

  /// Debug log - only in debug mode
  static void debug(String message, {Object? data}) {
    if (kDebugMode) {
      _logger.d('$message${data != null ? '\n$data' : ''}');
    }
  }

  /// Info log
  static void info(String message, {Object? data}) {
    _logger.i('$message${data != null ? '\n$data' : ''}');
  }

  /// Warning log
  static void warning(String message, {Object? data}) {
    _logger.w('$message${data != null ? '\n$data' : ''}');
  }

  /// Error log
  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log API request
  static void apiRequest({
    required String method,
    required String path,
    Map<String, dynamic>? headers,
    Object? body,
  }) {
    if (kDebugMode) {
      _logger.d('''
🌐 API REQUEST
   Method: $method
   Path: $path
   ${headers != null ? 'Headers: $headers' : ''}
   ${body != null ? 'Body: $body' : ''}
''');
    }
  }

  /// Log API response
  static void apiResponse({
    required String method,
    required String path,
    required int statusCode,
    Object? body,
    Duration? duration,
  }) {
    if (kDebugMode) {
      final emoji = statusCode >= 200 && statusCode < 300 ? '✅' : '❌';
      _logger.d('''
$emoji API RESPONSE
   Method: $method
   Path: $path
   Status: $statusCode
   ${duration != null ? 'Duration: ${duration.inMilliseconds}ms' : ''}
   ${body != null ? 'Body: $body' : ''}
''');
    }
  }

  /// Log database operation
  static void database({
    required String operation,
    required String table,
    Object? data,
  }) {
    if (kDebugMode) {
      _logger.d('''
💾 DATABASE
   Operation: $operation
   Table: $table
   ${data != null ? 'Data: $data' : ''}
''');
    }
  }

  /// Log sync operation
  static void sync({
    required String operation,
    String? entity,
    int? count,
  }) {
    _logger.i('''
🔄 SYNC
   Operation: $operation
   ${entity != null ? 'Entity: $entity' : ''}
   ${count != null ? 'Count: $count' : ''}
''');
  }

  /// Log user action
  static void userAction({
    required String action,
    Map<String, dynamic>? params,
  }) {
    if (kDebugMode) {
      _logger.d('''
👤 USER ACTION
   Action: $action
   ${params != null ? 'Params: $params' : ''}
''');
    }
  }
}
