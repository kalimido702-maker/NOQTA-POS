/// ==================== Auth Entity ====================
/// Domain entity for authenticated user.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';
part 'auth_user.g.dart';

@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String username,
    required String name,
    String? email,
    String? phone,
    String? roleId,
    String? roleName,
    @Default([]) List<String> permissions,
    @Default(false) bool isAdmin,
    @Default(true) bool isActive,
    @Default('') String licenseKey,
    DateTime? licenseExpiry,
    DateTime? createdAt,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

/// Auth session information
@freezed
class AuthSession with _$AuthSession {
  const AuthSession._();

  const factory AuthSession({
    required AuthUser user,
    required String accessToken,
    String? refreshToken,
    required DateTime expiresAt,
    @Default(false) bool isOffline, // For offline login sessions
  }) = _AuthSession;

  /// Check if session is valid (not expired)
  bool get isValid => DateTime.now().isBefore(expiresAt);

  factory AuthSession.fromJson(Map<String, dynamic> json) =>
      _$AuthSessionFromJson(json);
}
