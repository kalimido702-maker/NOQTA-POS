/// ==================== Product Providers ====================
/// Riverpod providers for products feature.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/products_dao.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../data/repositories/product_repository_impl.dart';

// ==================== Database Providers ====================

final productsDaoProvider = Provider<ProductsDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ProductsDao(db);
});

// ==================== Repository Provider ====================

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(productsDaoProvider));
});

// ==================== State Providers ====================

/// Watch active products with details
final activeProductsProvider = StreamProvider<List<ProductWithDetails>>((ref) {
  final repository = ref.watch(productRepositoryProvider);
  return repository.watchActiveProducts();
});

/// Watch active categories
final activeCategoriesProvider = StreamProvider<List<Category>>((ref) {
  final repository = ref.watch(productRepositoryProvider);
  return repository.watchActiveCategories();
});

/// Search query state
final productSearchQueryProvider = StateProvider<String>((ref) => '');

/// Selected category filter
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

/// Filtered products based on search and category
final filteredProductsProvider = Provider<AsyncValue<List<ProductWithDetails>>>(
  (ref) {
    final productsAsync = ref.watch(activeProductsProvider);
    final searchQuery = ref.watch(productSearchQueryProvider).toLowerCase();
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return productsAsync.when(
      loading: () => const AsyncValue.loading(),
      error: (error, stack) => AsyncValue.error(error, stack),
      data: (products) {
        var filtered = products;

        // Filter by category
        if (selectedCategory != null) {
          filtered = filtered
              .where((p) => p.product.categoryId == selectedCategory)
              .toList();
        }

        // Filter by search query
        if (searchQuery.isNotEmpty) {
          filtered = filtered.where((p) {
            final product = p.product;
            return product.name.toLowerCase().contains(searchQuery) ||
                (product.barcode?.toLowerCase().contains(searchQuery) ??
                    false) ||
                (product.sku?.toLowerCase().contains(searchQuery) ?? false);
          }).toList();
        }

        return AsyncValue.data(filtered);
      },
    );
  },
);

// ==================== Product CRUD Notifier ====================

class ProductNotifier extends StateNotifier<AsyncValue<void>> {
  final ProductRepository _repository;

  ProductNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<bool> create(Product product) async {
    state = const AsyncValue.loading();
    final result = await _repository.createProduct(product);
    return result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncValue.data(null);
        return true;
      },
    );
  }

  Future<bool> update(Product product) async {
    state = const AsyncValue.loading();
    final result = await _repository.updateProduct(product);
    return result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncValue.data(null);
        return true;
      },
    );
  }

  Future<bool> delete(String id) async {
    state = const AsyncValue.loading();
    final result = await _repository.deleteProduct(id);
    return result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncValue.data(null);
        return true;
      },
    );
  }
}

final productNotifierProvider =
    StateNotifierProvider<ProductNotifier, AsyncValue<void>>((ref) {
      return ProductNotifier(ref.watch(productRepositoryProvider));
    });
