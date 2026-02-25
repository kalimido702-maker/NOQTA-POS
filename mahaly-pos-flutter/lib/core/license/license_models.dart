/// ==================== License Data Model ====================
/// Matches Electron's LicenseData structure exactly.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'license_models.freezed.dart';
part 'license_models.g.dart';

/// License data stored locally (encrypted)
@freezed
class LicenseData with _$LicenseData {
  const factory LicenseData({
    required String licenseKey,
    required String deviceId,
    required DateTime activationDate,
    DateTime? expiryDate,
    String? customerName,
    List<String>? features,
    int? maxDevices,
    DateTime? lastOnlineCheck,
    @Default(false) bool serverValidated,
    // Sync credentials from server
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    // Sync settings from server
    @Default(300000) int syncInterval,
    @Default(true) bool enableSync,
    @Default(false) bool enableOfflineMode,
    @Default(true) bool autoUpdate,
  }) = _LicenseData;

  factory LicenseData.fromJson(Map<String, dynamic> json) =>
      _$LicenseDataFromJson(json);
}

/// License verification result
@freezed
class LicenseResult with _$LicenseResult {
  const LicenseResult._();

  const factory LicenseResult.valid({
    required LicenseData data,
    @Default('الترخيص صالح') String message,
  }) = LicenseValid;

  const factory LicenseResult.invalid({required String message, String? code}) =
      LicenseInvalid;

  const factory LicenseResult.loading() = LicenseLoading;

  bool get isValid => this is LicenseValid;

  LicenseData? get data => maybeMap(valid: (v) => v.data, orElse: () => null);
}

/// Server response for license activation/verification
@freezed
class LicenseServerResponse with _$LicenseServerResponse {
  const factory LicenseServerResponse({
    required bool success,
    required String message,
    @Default(false) bool valid,
    String? deviceId,
    String? expiryDate,
    String? customerName,
    @Default(false) bool isAlreadyActivated,
    String? activatedDeviceId,
    // Sync credentials
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    // Sync settings
    int? syncInterval,
    bool? enableSync,
    bool? enableOfflineMode,
    bool? autoUpdate,
    // Features
    List<String>? features,
  }) = _LicenseServerResponse;

  factory LicenseServerResponse.fromJson(Map<String, dynamic> json) =>
      _$LicenseServerResponseFromJson(json);
}
