/// POS Data Provider - Loads all POS data from database.
/// Provides reactive streams for products, categories, customers, etc.

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/pos_product.dart';
import '../../domain/repositories/pos_repository.dart';

/// POS Data State - holds all loaded data
class POSDataState {
  final List<POSProduct> products;
  final List<ProductCategory> categories;
  final List<Customer> customers;
  final List<PriceType> priceTypes;
  final List<PaymentMethod> paymentMethods;
  final bool isLoading;
  final String? error;

  const POSDataState({
    this.products = const [],
    this.categories = const [],
    this.customers = const [],
    this.priceTypes = const [],
    this.paymentMethods = const [],
    this.isLoading = true,
    this.error,
  });

  POSDataState copyWith({
    List<POSProduct>? products,
    List<ProductCategory>? categories,
    List<Customer>? customers,
    List<PriceType>? priceTypes,
    List<PaymentMethod>? paymentMethods,
    bool? isLoading,
    String? error,
  }) {
    return POSDataState(
      products: products ?? this.products,
      categories: categories ?? this.categories,
      customers: customers ?? this.customers,
      priceTypes: priceTypes ?? this.priceTypes,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// POS Data Notifier - manages loading POS data
class POSDataNotifier extends StateNotifier<POSDataState> {
  final AppDatabase _db;

  POSDataNotifier(this._db) : super(const POSDataState()) {
    loadData();
  }

  Future<void> loadData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Load products
      final productsDao = _db.productsDao;
      final productEntities = await productsDao.getAllProducts();
      final categoryEntities = await productsDao.getAllCategories();
      final priceTypeEntities = await productsDao.getAllPriceTypes();

      // Create lookups
      final categoriesMap = {for (var c in categoryEntities) c.id: c};

      // Get stock for products (from product_stock table)
      // For now, use minStock as placeholder (real stock needs warehouse query)

      // Convert to POSProducts
      final products = productEntities.where((p) => p.isActive).map((p) {
        final category = p.categoryId != null
            ? categoriesMap[p.categoryId]
            : null;

        return POSProduct(
          id: p.id,
          name: p.name,
          nameAr: p.name, // Products table doesn't have nameAr, use name
          price: p.salePrice,
          stock: p.minStock, // Using minStock as placeholder for now
          barcode: p.barcode,
          categoryId: p.categoryId,
          categoryName: category?.nameAr ?? category?.name,
          image: p.image,
        );
      }).toList();

      // Convert categories
      final categories = categoryEntities.where((c) => c.isActive).map((c) {
        return ProductCategory(
          id: c.id,
          nameAr: c.nameAr,
          name: c.name,
          active: c.isActive,
        );
      }).toList();

      // Convert price types
      final priceTypes = priceTypeEntities.map((pt) {
        return PriceType(
          id: pt.id,
          name: pt.name,
          isDefault: pt.isDefault,
          displayOrder: pt.displayOrder,
        );
      }).toList();

      // Load customers
      final customersDao = _db.customersDao;
      final customerEntities = await customersDao.getAllCustomers();
      final customers = customerEntities.where((c) => c.isActive).map((c) {
        return Customer(
          id: c.id,
          name: c.name,
          phone: c.phone,
          address: c.address,
          creditBalance: c.balance,
        );
      }).toList();

      // Load payment methods directly from DB
      final paymentMethodEntities = await _db.select(_db.paymentMethods).get();
      final paymentMethods = paymentMethodEntities
          .where((pm) => pm.isActive)
          .map((pm) {
            return PaymentMethod(
              id: pm.id,
              name: pm.name,
              type: pm.type,
              isActive: pm.isActive,
              isDefault: pm.type == 'cash',
            );
          })
          .toList();

      state = POSDataState(
        products: products,
        categories: categories,
        customers: customers,
        priceTypes: priceTypes,
        paymentMethods: paymentMethods,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Refresh all data
  Future<void> refresh() => loadData();

  /// Add new customer and refresh list
  Future<void> addCustomer(Customer customer) async {
    await _db.customersDao.insertCustomer(
      CustomersCompanion.insert(
        id: customer.id,
        name: customer.name,
        phone: Value(customer.phone),
        address: Value(customer.address),
        balance: Value(customer.creditBalance),
      ),
    );
    await loadData();
  }
}

/// POS Data Provider
final posDataProvider = StateNotifierProvider<POSDataNotifier, POSDataState>((
  ref,
) {
  final db = ref.watch(appDatabaseProvider);
  return POSDataNotifier(db);
});

/// Selected Price Type Provider
final selectedPriceTypeProvider = StateProvider<String?>((ref) {
  final posData = ref.watch(posDataProvider);
  return posData.priceTypes
      .where((pt) => pt.isDefault)
      .map((pt) => pt.id)
      .firstOrNull;
});

/// Selected Customer Provider (null = cash customer)
final selectedCustomerProvider = StateProvider<String?>((ref) => null);

/// Payment Type Provider (cash, credit, installment)
final paymentTypeProvider = StateProvider<String>((ref) => 'cash');
