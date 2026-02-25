/// ==================== Product Repository Implementation ====================

import 'package:fpdart/fpdart.dart' hide Unit;

import '../../../../core/database/daos/products_dao.dart';
import '../../../../core/network/api_result.dart';
import '../../../../shared/domain/failures/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../mappers/product_mappers.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductsDao _productsDao;

  ProductRepositoryImpl(this._productsDao);

  // ==================== Products ====================

  @override
  Future<ApiResult<List<Product>>> getAllProducts() async {
    try {
      final entities = await _productsDao.getAllProducts();
      final products = entities.map((e) => e.toProduct()).toList();
      return Right(products);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Stream<List<ProductWithDetails>> watchActiveProducts() {
    return _productsDao.watchActiveProducts().asyncMap((entities) async {
      final List<ProductWithDetails> result = [];

      for (final entity in entities) {
        final product = entity.toProduct();

        // Get category
        Category? category;
        if (product.categoryId != null) {
          final categories = await _productsDao.getAllCategories();
          final catEntity = categories
              .where((c) => c.id == product.categoryId)
              .firstOrNull;
          category = catEntity?.toCategory();
        }

        // Get unit
        Unit? unit;
        if (product.unitId != null) {
          final units = await _productsDao.getAllUnits();
          final unitEntity = units
              .where((u) => u.id == product.unitId)
              .firstOrNull;
          unit = unitEntity?.toUnit();
        }

        // Get stock
        final stock = await _productsDao.getTotalStock(product.id);

        // Get product units
        final productUnitEntities = await _productsDao.getProductUnits(
          product.id,
        );
        final productUnits = productUnitEntities
            .map((e) => e.toProductUnit())
            .toList();

        result.add(
          ProductWithDetails(
            product: product,
            category: category,
            unit: unit,
            currentStock: stock,
            productUnits: productUnits,
          ),
        );
      }

      return result;
    });
  }

  @override
  Future<ApiResult<Product>> getProductById(String id) async {
    try {
      final entity = await _productsDao.getProductById(id);
      if (entity == null) {
        return const Left(CacheFailure(code: 'NOT_FOUND'));
      }
      return Right(entity.toProduct());
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<Product>> getProductByBarcode(String barcode) async {
    try {
      // First check in products table
      var entity = await _productsDao.getProductByBarcode(barcode);

      // If not found, check in product units
      if (entity == null) {
        final productUnit = await _productsDao.getProductUnitByBarcode(barcode);
        if (productUnit != null) {
          entity = await _productsDao.getProductById(productUnit.productId);
        }
      }

      if (entity == null) {
        return const Left(CacheFailure(code: 'NOT_FOUND'));
      }
      return Right(entity.toProduct());
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<List<Product>>> searchProducts(String query) async {
    try {
      final entities = await _productsDao.searchProducts(query);
      final products = entities.map((e) => e.toProduct()).toList();
      return Right(products);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<List<Product>>> getProductsByCategory(
    String categoryId,
  ) async {
    try {
      final entities = await _productsDao.getProductsByCategory(categoryId);
      final products = entities.map((e) => e.toProduct()).toList();
      return Right(products);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<Product>> createProduct(Product product) async {
    try {
      await _productsDao.insertProduct(product.toProductCompanion());
      return Right(product);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<Product>> updateProduct(Product product) async {
    try {
      await _productsDao.updateProduct(product.toProductCompanion());
      return Right(product);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<ApiResult<void>> deleteProduct(String id) async {
    try {
      await _productsDao.deleteProduct(id);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  // ==================== Categories ====================

  @override
  Future<ApiResult<List<Category>>> getAllCategories() async {
    try {
      final entities = await _productsDao.getAllCategories();
      final categories = entities.map((e) => e.toCategory()).toList();
      return Right(categories);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Stream<List<Category>> watchActiveCategories() {
    return _productsDao.watchActiveCategories().map(
      (entities) => entities.map((e) => e.toCategory()).toList(),
    );
  }

  @override
  Future<ApiResult<Category>> createCategory(Category category) async {
    try {
      await _productsDao.insertCategory(category.toCategoryCompanion());
      return Right(category);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  // ==================== Units ====================

  @override
  Future<ApiResult<List<Unit>>> getAllUnits() async {
    try {
      final entities = await _productsDao.getAllUnits();
      final units = entities.map((e) => e.toUnit()).toList();
      return Right(units);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }

  @override
  Future<Unit?> getDefaultUnit() async {
    final entity = await _productsDao.getDefaultUnit();
    return entity?.toUnit();
  }

  // ==================== Stock ====================

  @override
  Future<double> getProductStock(String productId) async {
    return _productsDao.getTotalStock(productId);
  }

  @override
  Future<ApiResult<void>> updateProductStock(
    String productId,
    String warehouseId,
    double quantity,
  ) async {
    try {
      await _productsDao.updateStock(productId, warehouseId, quantity);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(originalError: e));
    }
  }
}
