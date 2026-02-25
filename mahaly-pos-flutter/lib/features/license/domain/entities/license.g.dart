// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'license.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LicenseImpl _$$LicenseImplFromJson(Map<String, dynamic> json) =>
    _$LicenseImpl(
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

Map<String, dynamic> _$$LicenseImplToJson(_$LicenseImpl instance) =>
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
