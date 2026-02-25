// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PermissionImpl _$$PermissionImplFromJson(Map<String, dynamic> json) =>
    _$PermissionImpl(
      code: json['code'] as String,
      nameAr: json['nameAr'] as String,
      nameEn: json['nameEn'] as String?,
      category: json['category'] as String,
      autoGrant: json['autoGrant'] as bool? ?? false,
      isCore: json['isCore'] as bool? ?? false,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$PermissionImplToJson(_$PermissionImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'nameAr': instance.nameAr,
      'nameEn': instance.nameEn,
      'category': instance.category,
      'autoGrant': instance.autoGrant,
      'isCore': instance.isCore,
      'description': instance.description,
    };
