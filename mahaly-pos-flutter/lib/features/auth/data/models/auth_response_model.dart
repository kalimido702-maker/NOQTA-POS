/// ==================== Auth Response Model ====================
/// Data model for API auth response.

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/auth_user.dart';

part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

@freezed
class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({
    required AuthUserModel user,
    required String accessToken,
    String? refreshToken,
    required int expiresIn,
  }) = _AuthResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
}

@freezed
class AuthUserModel with _$AuthUserModel {
  const factory AuthUserModel({
    required String id,
    required String username,
    required String name,
    String? email,
    String? phone,
    @JsonKey(name: 'role_id') String? roleId,
    @JsonKey(name: 'role_name') String? roleName,
    @Default([]) List<String> permissions,
    @JsonKey(name: 'is_admin') @Default(false) bool isAdmin,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'license_key') required String licenseKey,
    @JsonKey(name: 'license_expiry') DateTime? licenseExpiry,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AuthUserModel;

  factory AuthUserModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserModelFromJson(json);

  const AuthUserModel._();

  /// Convert to domain entity
  AuthUser toDomain() {
    return AuthUser(
      id: id,
      username: username,
      name: name,
      email: email,
      phone: phone,
      roleId: roleId,
      roleName: roleName,
      permissions: permissions,
      isAdmin: isAdmin,
      isActive: isActive,
      licenseKey: licenseKey,
      licenseExpiry: licenseExpiry,
      createdAt: createdAt,
    );
  }

  /// Create from domain entity
  factory AuthUserModel.fromDomain(AuthUser user) {
    return AuthUserModel(
      id: user.id,
      username: user.username,
      name: user.name,
      email: user.email,
      phone: user.phone,
      roleId: user.roleId,
      roleName: user.roleName,
      permissions: user.permissions,
      isAdmin: user.isAdmin,
      isActive: user.isActive,
      licenseKey: user.licenseKey,
      licenseExpiry: user.licenseExpiry,
      createdAt: user.createdAt ?? DateTime.now(),
    );
  }
}
