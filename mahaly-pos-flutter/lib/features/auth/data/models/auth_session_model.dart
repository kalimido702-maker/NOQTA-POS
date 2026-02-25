/// ==================== Auth Session Model ====================

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/auth_user.dart';
import 'auth_response_model.dart';

part 'auth_session_model.freezed.dart';
part 'auth_session_model.g.dart';

@freezed
class AuthSessionModel with _$AuthSessionModel {
  const factory AuthSessionModel({
    required AuthUserModel user,
    required String accessToken,
    String? refreshToken,
    required DateTime expiresAt,
    @Default(false) bool isOffline,
  }) = _AuthSessionModel;

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) =>
      _$AuthSessionModelFromJson(json);

  const AuthSessionModel._();

  /// Convert to domain entity
  AuthSession toDomain() {
    return AuthSession(
      user: user.toDomain(),
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiresAt: expiresAt,
      isOffline: isOffline,
    );
  }

  /// Create from domain entity
  factory AuthSessionModel.fromDomain(AuthSession session) {
    return AuthSessionModel(
      user: AuthUserModel.fromDomain(session.user),
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
      expiresAt: session.expiresAt,
      isOffline: session.isOffline,
    );
  }

  /// Create from API response
  factory AuthSessionModel.fromResponse(AuthResponseModel response) {
    return AuthSessionModel(
      user: response.user,
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
      expiresAt: DateTime.now().add(Duration(seconds: response.expiresIn)),
      isOffline: false,
    );
  }
}
