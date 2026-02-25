/// ==================== Product Entity ====================
/// Domain entity for products.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    String? barcode,
    String? sku,
    String? categoryId,
    String? unitId,
    @Default(0.0) double costPrice,
    @Default(0.0) double salePrice,
    double? wholesalePrice,
    double? minPrice,
    @Default(0.0) double taxRate,
    @Default(false) bool isTaxIncluded,
    String? description,
    String? image,
    @Default(0) int minStock,
    @Default(true) bool trackStock,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    // Sync fields
    @Default('pending') String syncStatus,
    DateTime? lastSyncedAt,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

@freezed
class ProductWithDetails with _$ProductWithDetails {
  const factory ProductWithDetails({
    required Product product,
    Category? category,
    Unit? unit,
    @Default(0.0) double currentStock,
    @Default([]) List<ProductUnit> productUnits,
  }) = _ProductWithDetails;

  factory ProductWithDetails.fromJson(Map<String, dynamic> json) =>
      _$ProductWithDetailsFromJson(json);
}

@freezed
class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    String? nameAr,
    String? description,
    String? image,
    @Default(0) int displayOrder,
    @Default(true) bool isActive,
    DateTime? createdAt,
    @Default('pending') String syncStatus,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

@freezed
class Unit with _$Unit {
  const factory Unit({
    required String id,
    required String name,
    String? symbol,
    @Default(false) bool isDefault,
    DateTime? createdAt,
    @Default('pending') String syncStatus,
  }) = _Unit;

  factory Unit.fromJson(Map<String, dynamic> json) => _$UnitFromJson(json);
}

@freezed
class ProductUnit with _$ProductUnit {
  const factory ProductUnit({
    required String id,
    required String productId,
    required String unitId,
    String? barcode,
    @Default(1.0) double conversionFactor,
    @Default(0.0) double salePrice,
    double? costPrice,
    @Default(false) bool isDefault,
    DateTime? createdAt,
    @Default('pending') String syncStatus,
  }) = _ProductUnit;

  factory ProductUnit.fromJson(Map<String, dynamic> json) =>
      _$ProductUnitFromJson(json);
}

@freezed
class ProductStock with _$ProductStock {
  const factory ProductStock({
    required String id,
    required String productId,
    required String warehouseId,
    @Default(0.0) double quantity,
    @Default(0.0) double reservedQuantity,
    DateTime? updatedAt,
    @Default('pending') String syncStatus,
  }) = _ProductStock;

  factory ProductStock.fromJson(Map<String, dynamic> json) =>
      _$ProductStockFromJson(json);
}
