// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'license_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LicenseDataImpl _$$LicenseDataImplFromJson(Map<String, dynamic> json) =>
    _$LicenseDataImpl(
      licenseKey: json['licenseKey'] as String,
      deviceId: json['deviceId'] as String,
      activationDate: DateTime.parse(json['activationDate'] as String),
      expiryDate: json['expiryDate'] == null
          ? null
          : DateTime.parse(json['expiryDate'] as String),
      customerName: json['customerName'] as String?,
      features: (json['features'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      maxDevices: (json['maxDevices'] as num?)?.toInt(),
      lastOnlineCheck: json['lastOnlineCheck'] == null
          ? null
          : DateTime.parse(json['lastOnlineCheck'] as String),
      serverValidated: json['serverValidated'] as bool? ?? false,
      clientId: json['clientId'] as String?,
      branchId: json['branchId'] as String?,
      syncToken: json['syncToken'] as String?,
      merchantName: json['merchantName'] as String?,
      syncInterval: (json['syncInterval'] as num?)?.toInt() ?? 300000,
      enableSync: json['enableSync'] as bool? ?? true,
      enableOfflineMode: json['enableOfflineMode'] as bool? ?? false,
      autoUpdate: json['autoUpdate'] as bool? ?? true,
    );

Map<String, dynamic> _$$LicenseDataImplToJson(_$LicenseDataImpl instance) =>
    <String, dynamic>{
      'licenseKey': instance.licenseKey,
      'deviceId': instance.deviceId,
      'activationDate': instance.activationDate.toIso8601String(),
      'expiryDate': instance.expiryDate?.toIso8601String(),
      'customerName': instance.customerName,
      'features': instance.features,
      'maxDevices': instance.maxDevices,
      'lastOnlineCheck': instance.lastOnlineCheck?.toIso8601String(),
      'serverValidated': instance.serverValidated,
      'clientId': instance.clientId,
      'branchId': instance.branchId,
      'syncToken': instance.syncToken,
      'merchantName': instance.merchantName,
      'syncInterval': instance.syncInterval,
      'enableSync': instance.enableSync,
      'enableOfflineMode': instance.enableOfflineMode,
      'autoUpdate': instance.autoUpdate,
    };

_$LicenseServerResponseImpl _$$LicenseServerResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LicenseServerResponseImpl(
  success: json['success'] as bool,
  message: json['message'] as String,
  valid: json['valid'] as bool? ?? false,
  deviceId: json['deviceId'] as String?,
  expiryDate: json['expiryDate'] as String?,
  customerName: json['customerName'] as String?,
  isAlreadyActivated: json['isAlreadyActivated'] as bool? ?? false,
  activatedDeviceId: json['activatedDeviceId'] as String?,
  clientId: json['clientId'] as String?,
  branchId: json['branchId'] as String?,
  syncToken: json['syncToken'] as String?,
  merchantName: json['merchantName'] as String?,
  syncInterval: (json['syncInterval'] as num?)?.toInt(),
  enableSync: json['enableSync'] as bool?,
  enableOfflineMode: json['enableOfflineMode'] as bool?,
  autoUpdate: json['autoUpdate'] as bool?,
  features: (json['features'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$$LicenseServerResponseImplToJson(
  _$LicenseServerResponseImpl instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'valid': instance.valid,
  'deviceId': instance.deviceId,
  'expiryDate': instance.expiryDate,
  'customerName': instance.customerName,
  'isAlreadyActivated': instance.isAlreadyActivated,
  'activatedDeviceId': instance.activatedDeviceId,
  'clientId': instance.clientId,
  'branchId': instance.branchId,
  'syncToken': instance.syncToken,
  'merchantName': instance.merchantName,
  'syncInterval': instance.syncInterval,
  'enableSync': instance.enableSync,
  'enableOfflineMode': instance.enableOfflineMode,
  'autoUpdate': instance.autoUpdate,
  'features': instance.features,
};
