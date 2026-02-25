// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$POSProductImpl _$$POSProductImplFromJson(Map<String, dynamic> json) =>
    _$POSProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      nameAr: json['nameAr'] as String,
      price: (json['price'] as num).toDouble(),
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      barcode: json['barcode'] as String?,
      categoryId: json['categoryId'] as String?,
      categoryName: json['categoryName'] as String?,
      image: json['image'] as String?,
      prices: (json['prices'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$$POSProductImplToJson(_$POSProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'nameAr': instance.nameAr,
      'price': instance.price,
      'stock': instance.stock,
      'barcode': instance.barcode,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'image': instance.image,
      'prices': instance.prices,
    };
