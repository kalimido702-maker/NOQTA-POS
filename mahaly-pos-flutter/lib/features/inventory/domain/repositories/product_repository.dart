/// ==================== Product Repository ====================
/// Domain interface for product operations.

import '../../../../core/network/api_result.dart';
import '../entities/product.dart';

abstract class ProductRepository {
  // ==================== Products ====================

  /// Get all products
  Future<ApiResult<List<Product>>> getAllProducts();

  /// Get active products only
  Stream<List<ProductWithDetails>> watchActiveProducts();

  /// Get product by ID
  Future<ApiResult<Product>> getProductById(String id);

  /// Get product by barcode
  Future<ApiResult<Product>> getProductByBarcode(String barcode);

  /// Search products
  Future<ApiResult<List<Product>>> searchProducts(String query);

  /// Get products by category
  Future<ApiResult<List<Product>>> getProductsByCategory(String categoryId);

  /// Create product
  Future<ApiResult<Product>> createProduct(Product product);

  /// Update product
  Future<ApiResult<Product>> updateProduct(Product product);

  /// Delete product
  Future<ApiResult<void>> deleteProduct(String id);

  // ==================== Categories ====================

  /// Get all categories
  Future<ApiResult<List<Category>>> getAllCategories();

  /// Watch active categories
  Stream<List<Category>> watchActiveCategories();

  /// Create category
  Future<ApiResult<Category>> createCategory(Category category);

  // ==================== Units ====================

  /// Get all units
  Future<ApiResult<List<Unit>>> getAllUnits();

  /// Get default unit
  Future<Unit?> getDefaultUnit();

  // ==================== Stock ====================

  /// Get product stock
  Future<double> getProductStock(String productId);

  /// Update product stock
  Future<ApiResult<void>> updateProductStock(
    String productId,
    String warehouseId,
    double quantity,
  );
}
