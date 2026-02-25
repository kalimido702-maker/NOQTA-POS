// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartItemImpl _$$CartItemImplFromJson(Map<String, dynamic> json) =>
    _$CartItemImpl(
      id: json['id'] as String,
      productId: json['productId'] as String,
      nameAr: json['nameAr'] as String,
      name: json['name'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      unitId: json['unitId'] as String?,
      unitName: json['unitName'] as String?,
      priceTypeId: json['priceTypeId'] as String?,
      prices: (json['prices'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      productUnitId: json['productUnitId'] as String?,
      barcode: json['barcode'] as String?,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      categoryName: json['categoryName'] as String?,
    );

Map<String, dynamic> _$$CartItemImplToJson(_$CartItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'nameAr': instance.nameAr,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'unitId': instance.unitId,
      'unitName': instance.unitName,
      'priceTypeId': instance.priceTypeId,
      'prices': instance.prices,
      'productUnitId': instance.productUnitId,
      'barcode': instance.barcode,
      'stock': instance.stock,
      'categoryName': instance.categoryName,
    };
