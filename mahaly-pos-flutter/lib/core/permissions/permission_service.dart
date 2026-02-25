/// ==================== Permission Service ====================
/// Service for checking user permissions.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'permission_constants.dart';
import '../database/app_database.dart';
import '../database/daos/users_dao.dart';
import '../security/secure_storage.dart';
import '../logging/logger_service.dart';

/// Permission service for checking user permissions
class PermissionService {
  final AppDatabase _db;

  // Cache current user and their permissions
  UserEntity? _currentUser;
  RoleEntity? _currentRole;
  Set<String> _userPermissions = {};
  bool _isAdmin = false;

  PermissionService(this._db);

  /// Initialize permission service with current user
  Future<void> initialize() async {
    await loadCurrentUser();
  }

  /// Load current user and their permissions
  Future<void> loadCurrentUser() async {
    try {
      final userId = await SecureStorage.read(key: SecureStorage.keyUserId);
      if (userId == null) {
        _clearCache();
        return;
      }

      final usersDao = UsersDao(_db);
      final user = await usersDao.getUserById(userId);

      if (user == null) {
        _clearCache();
        return;
      }

      _currentUser = user;

      // Load role and permissions
      if (user.roleId != null) {
        _currentRole = await usersDao.getRoleById(user.roleId!);

        if (_currentRole != null) {
          // Parse permissions JSON
          _userPermissions = _parsePermissions(_currentRole!.permissions);
          _isAdmin = _currentRole!.nameEn.toLowerCase().contains('admin');
        }
      }

      // Add all auto-granted permissions
      _userPermissions.addAll(Permissions.autoGranted.map((p) => p.code));

      AppLogger.info(
        'Permissions loaded: ${_userPermissions.length} permissions',
      );
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to load user permissions',
        error: e,
        stackTrace: stackTrace,
      );
      _clearCache();
    }
  }

  /// Check if user has a specific permission
  bool hasPermission(String permissionCode) {
    // Admin has all permissions
    if (_isAdmin) return true;

    // Core permissions are always granted if user is logged in
    final permission = Permissions.all
        .where((p) => p.code == permissionCode)
        .firstOrNull;

    if (permission?.isCore == true && _currentUser != null) {
      return true;
    }

    // Check wildcard permissions (e.g., 'pos.*')
    for (final userPerm in _userPermissions) {
      if (_matchesWildcard(userPerm, permissionCode)) {
        return true;
      }
    }

    // Check direct permission
    return _userPermissions.contains(permissionCode);
  }

  /// Check multiple permissions (user must have ALL)
  bool hasAllPermissions(List<String> permissionCodes) {
    return permissionCodes.every(hasPermission);
  }

  /// Check multiple permissions (user must have ANY)
  bool hasAnyPermission(List<String> permissionCodes) {
    return permissionCodes.any(hasPermission);
  }

  /// Get all user permissions
  Set<String> getAllPermissions() {
    return Set.unmodifiable(_userPermissions);
  }

  /// Check if current user is admin
  bool get isAdmin => _isAdmin;

  /// Get current user
  UserEntity? get currentUser => _currentUser;

  /// Get current role
  RoleEntity? get currentRole => _currentRole;

  /// Clear cached permissions (e.g., on logout)
  void _clearCache() {
    _currentUser = null;
    _currentRole = null;
    _userPermissions = {};
    _isAdmin = false;
  }

  /// Parse permissions from JSON string
  Set<String> _parsePermissions(String permissionsJson) {
    try {
      final List<dynamic> permissionsList = (permissionsJson as List?) ?? [];
      return permissionsList.map((p) => p.toString()).toSet();
    } catch (e) {
      AppLogger.error('Failed to parse permissions JSON', error: e);
      return {};
    }
  }

  /// Check if a permission matches a wildcard pattern
  bool _matchesWildcard(String pattern, String permission) {
    if (pattern == '*') return true; // Match all
    if (!pattern.contains('*')) return pattern == permission; // Exact match

    // Convert wildcard to regex
    final regexPattern = pattern.replaceAll('.', r'\.').replaceAll('*', '.*');

    return RegExp('^$regexPattern\$').hasMatch(permission);
  }
}

/// Provider for Permission Service
final permissionServiceProvider = Provider<PermissionService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final service = PermissionService(db);
  return service;
});

/// Provider for checking a specific permission
final permissionProvider = Provider.family<bool, String>((ref, permissionCode) {
  final service = ref.watch(permissionServiceProvider);
  return service.hasPermission(permissionCode);
});

/// Provider for checking if user is admin
final isAdminProvider = Provider<bool>((ref) {
  final service = ref.watch(permissionServiceProvider);
  return service.isAdmin;
});

/// Provider for current user
final currentUserProvider = Provider<UserEntity?>((ref) {
  final service = ref.watch(permissionServiceProvider);
  return service.currentUser;
});
