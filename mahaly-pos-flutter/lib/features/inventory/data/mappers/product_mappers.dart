/// ==================== Product Mappers ====================
/// Convert between domain entities and database entities.

import 'package:drift/drift.dart';

// Import generated database classes (contains entity types)
import '../../../../core/database/app_database.dart';
import '../../domain/entities/product.dart' as domain;

extension ProductEntityMapper on ProductEntity {
  domain.Product toProduct() {
    return domain.Product(
      id: id,
      name: name,
      barcode: barcode,
      sku: sku,
      categoryId: categoryId,
      unitId: unitId,
      costPrice: costPrice,
      salePrice: salePrice,
      wholesalePrice: wholesalePrice,
      minPrice: minPrice,
      taxRate: taxRate,
      isTaxIncluded: isTaxIncluded,
      description: description,
      image: image,
      minStock: minStock,
      trackStock: trackStock,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      syncStatus: syncStatus,
      lastSyncedAt: lastSyncedAt,
    );
  }
}

extension ProductDomainMapper on domain.Product {
  ProductsCompanion toProductCompanion() {
    return ProductsCompanion.insert(
      id: id,
      name: name,
      barcode: Value(barcode),
      sku: Value(sku),
      categoryId: Value(categoryId),
      unitId: Value(unitId),
      costPrice: Value(costPrice),
      salePrice: Value(salePrice),
      wholesalePrice: Value(wholesalePrice),
      minPrice: Value(minPrice),
      taxRate: Value(taxRate),
      isTaxIncluded: Value(isTaxIncluded),
      description: Value(description),
      image: Value(image),
      minStock: Value(minStock),
      trackStock: Value(trackStock),
      isActive: Value(isActive),
      syncStatus: Value(syncStatus),
    );
  }
}

extension CategoryEntityMapper on ProductCategoryEntity {
  domain.Category toCategory() {
    return domain.Category(
      id: id,
      name: name,
      nameAr: nameAr,
      description: description,
      image: image,
      displayOrder: displayOrder,
      isActive: isActive,
      createdAt: createdAt,
      syncStatus: syncStatus,
    );
  }
}

extension CategoryDomainMapper on domain.Category {
  ProductCategoriesCompanion toCategoryCompanion() {
    return ProductCategoriesCompanion.insert(
      id: id,
      name: name,
      nameAr: nameAr ?? name,
      description: Value(description),
      image: Value(image),
      displayOrder: Value(displayOrder),
      isActive: Value(isActive),
      syncStatus: Value(syncStatus),
    );
  }
}

extension UnitEntityMapper on UnitEntity {
  domain.Unit toUnit() {
    return domain.Unit(
      id: id,
      name: name,
      symbol: symbol,
      isDefault: isDefault,
      createdAt: createdAt,
      syncStatus: syncStatus,
    );
  }
}

extension ProductUnitEntityMapper on ProductUnitEntity {
  domain.ProductUnit toProductUnit() {
    return domain.ProductUnit(
      id: id,
      productId: productId,
      unitId: unitId,
      barcode: barcode,
      conversionFactor: conversionFactor,
      salePrice: salePrice,
      costPrice: costPrice,
      isDefault: isDefault,
      createdAt: createdAt,
      syncStatus: syncStatus,
    );
  }
}

extension ProductStockEntityMapper on ProductStockEntity {
  domain.ProductStock toProductStock() {
    return domain.ProductStock(
      id: id,
      productId: productId,
      warehouseId: warehouseId,
      quantity: quantity,
      reservedQuantity: reservedQuantity,
      updatedAt: updatedAt,
      syncStatus: syncStatus,
    );
  }
}
