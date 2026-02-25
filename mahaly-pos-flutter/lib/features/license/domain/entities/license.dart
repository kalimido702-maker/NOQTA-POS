/// ==================== License Entity ====================
/// Domain entity for license data.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'license.freezed.dart';
part 'license.g.dart';

@freezed
class License with _$License {
  const factory License({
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
  }) = _License;

  factory License.fromJson(Map<String, dynamic> json) =>
      _$LicenseFromJson(json);
}

/// License verification status
enum LicenseStatus { loading, valid, invalid, expired }
