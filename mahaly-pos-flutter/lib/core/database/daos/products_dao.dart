/// ==================== Products DAO ====================

import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/products_table.dart';

part 'products_dao.g.dart';

@DriftAccessor(
  tables: [
    Products,
    ProductCategories,
    ProductUnits,
    Units,
    Warehouses,
    ProductStock,
    PriceTypes,
  ],
)
class ProductsDao extends DatabaseAccessor<AppDatabase>
    with _$ProductsDaoMixin {
  ProductsDao(super.db);

  // ==================== Products ====================

  Future<List<ProductEntity>> getAllProducts() => select(products).get();

  Stream<List<ProductEntity>> watchAllProducts() => select(products).watch();

  Stream<List<ProductEntity>> watchActiveProducts() =>
      (select(products)..where((p) => p.isActive.equals(true))).watch();

  Future<ProductEntity?> getProductById(String id) =>
      (select(products)..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<ProductEntity?> getProductByBarcode(String barcode) => (select(
    products,
  )..where((p) => p.barcode.equals(barcode))).getSingleOrNull();

  Future<List<ProductEntity>> getProductsByCategory(String categoryId) =>
      (select(products)..where((p) => p.categoryId.equals(categoryId))).get();

  Future<List<ProductEntity>> searchProducts(String query) {
    return (select(products)..where(
          (p) =>
              p.name.contains(query) |
              p.barcode.contains(query) |
              p.sku.contains(query),
        ))
        .get();
  }

  Future<int> insertProduct(ProductsCompanion product) =>
      into(products).insert(product);

  Future<bool> updateProduct(ProductsCompanion product) =>
      update(products).replace(product as Insertable<ProductEntity>);

  Future<int> deleteProduct(String id) =>
      (delete(products)..where((p) => p.id.equals(id))).go();

  // ==================== Categories ====================

  Future<List<ProductCategoryEntity>> getAllCategories() =>
      select(productCategories).get();

  Stream<List<ProductCategoryEntity>> watchActiveCategories() => (select(
    productCategories,
  )..where((c) => c.isActive.equals(true))).watch();

  Future<int> insertCategory(ProductCategoriesCompanion category) =>
      into(productCategories).insert(category);

  Future<int> deleteCategory(String id) =>
      (delete(productCategories)..where((c) => c.id.equals(id))).go();

  // ==================== Units ====================

  Future<List<UnitEntity>> getAllUnits() => select(units).get();

  Future<UnitEntity?> getDefaultUnit() =>
      (select(units)..where((u) => u.isDefault.equals(true))).getSingleOrNull();

  // ==================== Product Units ====================

  Future<List<ProductUnitEntity>> getProductUnits(String productId) => (select(
    productUnits,
  )..where((pu) => pu.productId.equals(productId))).get();

  Future<ProductUnitEntity?> getProductUnitByBarcode(String barcode) => (select(
    productUnits,
  )..where((pu) => pu.barcode.equals(barcode))).getSingleOrNull();

  // ==================== Stock ====================

  Future<ProductStockEntity?> getProductStock(
    String productId,
    String warehouseId,
  ) =>
      (select(productStock)..where(
            (ps) =>
                ps.productId.equals(productId) &
                ps.warehouseId.equals(warehouseId),
          ))
          .getSingleOrNull();

  Future<double> getTotalStock(String productId) async {
    final stocks = await (select(
      productStock,
    )..where((ps) => ps.productId.equals(productId))).get();
    return stocks.fold<double>(0.0, (sum, s) => sum + s.quantity);
  }

  Future<void> updateStock(
    String productId,
    String warehouseId,
    double quantity,
  ) async {
    final existing = await getProductStock(productId, warehouseId);
    if (existing != null) {
      await (update(productStock)..where((ps) => ps.id.equals(existing.id)))
          .write(ProductStockCompanion(quantity: Value(quantity)));
    }
  }

  // ==================== Price Types ====================

  Future<List<PriceTypeEntity>> getAllPriceTypes() => select(priceTypes).get();

  Future<PriceTypeEntity?> getDefaultPriceType() => (select(
    priceTypes,
  )..where((pt) => pt.isDefault.equals(true))).getSingleOrNull();
}
