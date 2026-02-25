/// ==================== Auth Local Data Source ====================
/// Local data source for auth session persistence.

import 'dart:convert';

import 'package:fpdart/fpdart.dart';

import '../../../../core/security/secure_storage.dart';
import '../../../../core/network/api_result.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../models/auth_session_model.dart';

abstract class AuthLocalDataSource {
  Future<ApiResult<AuthSessionModel?>> getSession();
  Future<ApiResult<void>> saveSession(AuthSessionModel session);
  Future<ApiResult<void>> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _keySession = 'auth_session';

  @override
  Future<ApiResult<AuthSessionModel?>> getSession() async {
    try {
      final jsonString = await SecureStorage.read(key: _keySession);
      if (jsonString == null || jsonString.isEmpty) {
        return const Right(null);
      }

      // Parse JSON string to Map
      final sessionMap = jsonDecode(jsonString) as Map<String, dynamic>;

      return Right(AuthSessionModel.fromJson(sessionMap));
    } catch (e) {
      print('🔐 [SESSION] Error reading session: $e');
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<void>> saveSession(AuthSessionModel session) async {
    try {
      // Convert to JSON string
      final jsonString = jsonEncode(session.toJson());
      await SecureStorage.write(key: _keySession, value: jsonString);
      print('🔐 [SESSION] Session saved successfully');
      return const Right(null);
    } catch (e) {
      print('🔐 [SESSION] Error saving session: $e');
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<void>> clearSession() async {
    try {
      await SecureStorage.delete(key: _keySession);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }
}
