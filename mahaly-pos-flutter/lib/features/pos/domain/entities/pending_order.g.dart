// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PendingOrderImpl _$$PendingOrderImplFromJson(Map<String, dynamic> json) =>
    _$PendingOrderImpl(
      id: json['id'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      customerName: json['customerName'] as String?,
      customerId: json['customerId'] as String?,
      notes: json['notes'] as String?,
      priceTypeId: json['priceTypeId'] as String?,
      discountPercent: (json['discountPercent'] as num?)?.toDouble() ?? 0,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$PendingOrderImplToJson(_$PendingOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'items': instance.items,
      'createdAt': instance.createdAt.toIso8601String(),
      'customerName': instance.customerName,
      'customerId': instance.customerId,
      'notes': instance.notes,
      'priceTypeId': instance.priceTypeId,
      'discountPercent': instance.discountPercent,
      'discountAmount': instance.discountAmount,
    };
