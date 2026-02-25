/// ==================== Auth Repository Implementation ====================
/// Offline-first authentication: tries online first, falls back to local DB.

import 'package:fpdart/fpdart.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/database/app_database.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/auth_session_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final AppDatabase _database;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._database,
  );

  @override
  Future<ApiResult<AuthSession>> login({
    required String username,
    required String password,
  }) async {
    // 1. Try LOCAL authentication first (like Electron - local-first)
    final localResult = await _loginOffline(
      username: username,
      password: password,
    );

    // If local login succeeded, return it
    if (localResult.isRight()) {
      return localResult;
    }

    // 2. If local failed, try online authentication (for new users or password sync)
    try {
      final result = await _remoteDataSource.login(
        username: username,
        password: password,
      );

      return result.fold(
        (failure) {
          // If backend also fails, return the original local failure
          // (user doesn't exist locally AND backend failed)
          return localResult;
        },
        (response) async {
          final session = AuthSessionModel.fromResponse(response);

          // Save session
          await _localDataSource.saveSession(session);

          // Cache user locally for future offline login
          await _cacheUserForOffline(
            id: response.user.id,
            username: username,
            password: password,
            name: response.user.name,
            roleId: response.user.roleId,
          );

          return Right(session.toDomain());
        },
      );
    } catch (e) {
      // Network exception - return the local result (success or failure)
      return localResult;
    }
  }

  /// Offline login using local database
  Future<ApiResult<AuthSession>> _loginOffline({
    required String username,
    required String password,
  }) async {
    try {
      print('🔐 [LOGIN] Attempting local login for: $username');

      final usersDao = _database.usersDao;
      final user = await usersDao.authenticateLocal(
        username: username,
        password: password,
      );

      print('🔐 [LOGIN] User found: ${user != null}');

      if (user == null) {
        print('🔐 [LOGIN] ❌ Invalid credentials');
        return Left(AuthFailure.invalidCredentials());
      }

      print(
        '🔐 [LOGIN] ✅ User authenticated: ${user.id}, role: ${user.roleId}',
      );

      // Get role
      final role = user.roleId != null
          ? await usersDao.getRoleById(user.roleId!)
          : null;

      // Create local session
      final session = AuthSession(
        user: AuthUser(
          id: user.id,
          username: user.username,
          name: user.name ?? '',
          roleId: user.roleId ?? '',
          permissions: _parsePermissions(role?.permissions),
        ),
        accessToken: '', // Empty for offline
        refreshToken: '',
        expiresAt: DateTime.now().add(const Duration(days: 30)),
        isOffline: true,
      );

      // Save local session
      await _localDataSource.saveSession(AuthSessionModel.fromDomain(session));

      print('🔐 [LOGIN] ✅ Session saved successfully');
      return Right(session);
    } catch (e) {
      print('🔐 [LOGIN] ❌ Exception: $e');
      return Left(UnknownFailure(context: 'Offline login failed: $e'));
    }
  }

  /// Cache user credentials for offline access
  Future<void> _cacheUserForOffline({
    required String id,
    required String username,
    required String password,
    String? name,
    String? roleId,
  }) async {
    try {
      await _database.usersDao.saveUserFromRemote(
        id: id,
        username: username,
        password: password, // In production, should hash this
        name: name,
        roleId: roleId,
      );
    } catch (e) {
      // Log but don't fail - offline cache is optional
      print('Warning: Could not cache user for offline: $e');
    }
  }

  /// Parse permissions from JSON string
  List<String> _parsePermissions(String? permissionsJson) {
    if (permissionsJson == null || permissionsJson.isEmpty) {
      return [];
    }
    try {
      // Permissions stored as JSON object in Electron, parse accordingly
      return [];
    } catch (e) {
      return [];
    }
  }

  @override
  Future<ApiResult<AuthSession>> activateLicense({
    required String licenseKey,
    required String deviceId,
  }) async {
    final result = await _remoteDataSource.activateLicense(
      licenseKey: licenseKey,
      deviceId: deviceId,
    );

    return result.fold((failure) => Left(failure), (response) async {
      final session = AuthSessionModel.fromResponse(response);
      await _localDataSource.saveSession(session);
      return Right(session.toDomain());
    });
  }

  @override
  Future<ApiResult<bool>> validateLicense() {
    return _remoteDataSource.validateLicense();
  }

  @override
  Future<ApiResult<AuthSession>> refreshToken(String refreshToken) async {
    final result = await _remoteDataSource.refreshToken(refreshToken);

    return result.fold((failure) => Left(failure), (response) async {
      final session = AuthSessionModel.fromResponse(response);
      await _localDataSource.saveSession(session);
      return Right(session.toDomain());
    });
  }

  @override
  Future<ApiResult<void>> logout() async {
    return _localDataSource.clearSession();
  }

  @override
  Future<ApiResult<AuthSession?>> getCurrentSession() async {
    final result = await _localDataSource.getSession();
    return result.map((sessionModel) => sessionModel?.toDomain());
  }

  @override
  Future<bool> isLoggedIn() async {
    final result = await getCurrentSession();
    return result.fold(
      (failure) => false,
      (session) => session?.isValid ?? false,
    );
  }
}
