// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      barcode: json['barcode'] as String?,
      sku: json['sku'] as String?,
      categoryId: json['categoryId'] as String?,
      unitId: json['unitId'] as String?,
      costPrice: (json['costPrice'] as num?)?.toDouble() ?? 0.0,
      salePrice: (json['salePrice'] as num?)?.toDouble() ?? 0.0,
      wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
      minPrice: (json['minPrice'] as num?)?.toDouble(),
      taxRate: (json['taxRate'] as num?)?.toDouble() ?? 0.0,
      isTaxIncluded: json['isTaxIncluded'] as bool? ?? false,
      description: json['description'] as String?,
      image: json['image'] as String?,
      minStock: (json['minStock'] as num?)?.toInt() ?? 0,
      trackStock: json['trackStock'] as bool? ?? true,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      syncStatus: json['syncStatus'] as String? ?? 'pending',
      lastSyncedAt: json['lastSyncedAt'] == null
          ? null
          : DateTime.parse(json['lastSyncedAt'] as String),
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'barcode': instance.barcode,
      'sku': instance.sku,
      'categoryId': instance.categoryId,
      'unitId': instance.unitId,
      'costPrice': instance.costPrice,
      'salePrice': instance.salePrice,
      'wholesalePrice': instance.wholesalePrice,
      'minPrice': instance.minPrice,
      'taxRate': instance.taxRate,
      'isTaxIncluded': instance.isTaxIncluded,
      'description': instance.description,
      'image': instance.image,
      'minStock': instance.minStock,
      'trackStock': instance.trackStock,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'syncStatus': instance.syncStatus,
      'lastSyncedAt': instance.lastSyncedAt?.toIso8601String(),
    };

_$ProductWithDetailsImpl _$$ProductWithDetailsImplFromJson(
  Map<String, dynamic> json,
) => _$ProductWithDetailsImpl(
  product: Product.fromJson(json['product'] as Map<String, dynamic>),
  category: json['category'] == null
      ? null
      : Category.fromJson(json['category'] as Map<String, dynamic>),
  unit: json['unit'] == null
      ? null
      : Unit.fromJson(json['unit'] as Map<String, dynamic>),
  currentStock: (json['currentStock'] as num?)?.toDouble() ?? 0.0,
  productUnits:
      (json['productUnits'] as List<dynamic>?)
          ?.map((e) => ProductUnit.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ProductWithDetailsImplToJson(
  _$ProductWithDetailsImpl instance,
) => <String, dynamic>{
  'product': instance.product,
  'category': instance.category,
  'unit': instance.unit,
  'currentStock': instance.currentStock,
  'productUnits': instance.productUnits,
};

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      nameAr: json['nameAr'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      syncStatus: json['syncStatus'] as String? ?? 'pending',
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'nameAr': instance.nameAr,
      'description': instance.description,
      'image': instance.image,
      'displayOrder': instance.displayOrder,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'syncStatus': instance.syncStatus,
    };

_$UnitImpl _$$UnitImplFromJson(Map<String, dynamic> json) => _$UnitImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  symbol: json['symbol'] as String?,
  isDefault: json['isDefault'] as bool? ?? false,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  syncStatus: json['syncStatus'] as String? ?? 'pending',
);

Map<String, dynamic> _$$UnitImplToJson(_$UnitImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'symbol': instance.symbol,
      'isDefault': instance.isDefault,
      'createdAt': instance.createdAt?.toIso8601String(),
      'syncStatus': instance.syncStatus,
    };

_$ProductUnitImpl _$$ProductUnitImplFromJson(Map<String, dynamic> json) =>
    _$ProductUnitImpl(
      id: json['id'] as String,
      productId: json['productId'] as String,
      unitId: json['unitId'] as String,
      barcode: json['barcode'] as String?,
      conversionFactor: (json['conversionFactor'] as num?)?.toDouble() ?? 1.0,
      salePrice: (json['salePrice'] as num?)?.toDouble() ?? 0.0,
      costPrice: (json['costPrice'] as num?)?.toDouble(),
      isDefault: json['isDefault'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      syncStatus: json['syncStatus'] as String? ?? 'pending',
    );

Map<String, dynamic> _$$ProductUnitImplToJson(_$ProductUnitImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'unitId': instance.unitId,
      'barcode': instance.barcode,
      'conversionFactor': instance.conversionFactor,
      'salePrice': instance.salePrice,
      'costPrice': instance.costPrice,
      'isDefault': instance.isDefault,
      'createdAt': instance.createdAt?.toIso8601String(),
      'syncStatus': instance.syncStatus,
    };

_$ProductStockImpl _$$ProductStockImplFromJson(Map<String, dynamic> json) =>
    _$ProductStockImpl(
      id: json['id'] as String,
      productId: json['productId'] as String,
      warehouseId: json['warehouseId'] as String,
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
      reservedQuantity: (json['reservedQuantity'] as num?)?.toDouble() ?? 0.0,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      syncStatus: json['syncStatus'] as String? ?? 'pending',
    );

Map<String, dynamic> _$$ProductStockImplToJson(_$ProductStockImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'warehouseId': instance.warehouseId,
      'quantity': instance.quantity,
      'reservedQuantity': instance.reservedQuantity,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'syncStatus': instance.syncStatus,
    };
