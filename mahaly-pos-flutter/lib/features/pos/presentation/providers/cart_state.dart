/// Cart State - Riverpod state management for shopping cart.
/// Matches Electron POSv2 cart operations.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/pos_product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/pending_order.dart';

const _uuid = Uuid();

/// Cart state
class CartState {
  final List<CartItem> items;
  final String? selectedCustomerId;
  final String? selectedCustomerName;
  final String? selectedPriceTypeId;
  final String? selectedPaymentMethodId;
  final double discountPercent;
  final double discountAmount;
  final bool includeTax;
  final bool splitPaymentMode;
  final List<PaymentSplit> paymentSplits;
  final List<PendingOrder> pendingOrders;

  const CartState({
    this.items = const [],
    this.selectedCustomerId,
    this.selectedCustomerName,
    this.selectedPriceTypeId,
    this.selectedPaymentMethodId,
    this.discountPercent = 0,
    this.discountAmount = 0,
    this.includeTax = true,
    this.splitPaymentMode = false,
    this.paymentSplits = const [],
    this.pendingOrders = const [],
  });

  CartState copyWith({
    List<CartItem>? items,
    String? selectedCustomerId,
    String? selectedCustomerName,
    String? selectedPriceTypeId,
    String? selectedPaymentMethodId,
    double? discountPercent,
    double? discountAmount,
    bool? includeTax,
    bool? splitPaymentMode,
    List<PaymentSplit>? paymentSplits,
    List<PendingOrder>? pendingOrders,
    bool clearCustomer = false,
  }) {
    return CartState(
      items: items ?? this.items,
      selectedCustomerId: clearCustomer
          ? null
          : (selectedCustomerId ?? this.selectedCustomerId),
      selectedCustomerName: clearCustomer
          ? null
          : (selectedCustomerName ?? this.selectedCustomerName),
      selectedPriceTypeId: selectedPriceTypeId ?? this.selectedPriceTypeId,
      selectedPaymentMethodId:
          selectedPaymentMethodId ?? this.selectedPaymentMethodId,
      discountPercent: discountPercent ?? this.discountPercent,
      discountAmount: discountAmount ?? this.discountAmount,
      includeTax: includeTax ?? this.includeTax,
      splitPaymentMode: splitPaymentMode ?? this.splitPaymentMode,
      paymentSplits: paymentSplits ?? this.paymentSplits,
      pendingOrders: pendingOrders ?? this.pendingOrders,
    );
  }

  /// Check if cart is empty
  bool get isEmpty => items.isEmpty;

  /// Total item count
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Subtotal (sum of all items)
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.total);
}

/// Payment split for multi-payment
class PaymentSplit {
  final String methodId;
  final String methodName;
  final double amount;

  const PaymentSplit({
    required this.methodId,
    required this.methodName,
    required this.amount,
  });

  PaymentSplit copyWith({
    String? methodId,
    String? methodName,
    double? amount,
  }) {
    return PaymentSplit(
      methodId: methodId ?? this.methodId,
      methodName: methodName ?? this.methodName,
      amount: amount ?? this.amount,
    );
  }
}

/// Cart Notifier - manages cart state
class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(const CartState());

  /// Add product to cart
  void addToCart(
    POSProduct product, {
    String? unitId,
    String? unitName,
    String? productUnitId,
  }) {
    final existingIndex = state.items.indexWhere(
      (item) =>
          item.productId == product.id && item.productUnitId == productUnitId,
    );

    if (existingIndex >= 0) {
      // Increment quantity
      final existingItem = state.items[existingIndex];
      final updatedItem = CartItem(
        id: existingItem.id,
        productId: existingItem.productId,
        nameAr: existingItem.nameAr,
        name: existingItem.name,
        price: existingItem.price,
        quantity: existingItem.quantity + 1,
        unitId: existingItem.unitId,
        unitName: existingItem.unitName,
        priceTypeId: existingItem.priceTypeId,
        prices: existingItem.prices,
        productUnitId: existingItem.productUnitId,
        barcode: existingItem.barcode,
        stock: existingItem.stock,
        categoryName: existingItem.categoryName,
      );

      final newItems = [...state.items];
      newItems[existingIndex] = updatedItem;
      state = state.copyWith(items: newItems);
    } else {
      // Add new item
      final price = _getPriceForProduct(product, state.selectedPriceTypeId);
      final newItem = CartItem(
        id: _uuid.v4(),
        productId: product.id,
        nameAr: product.nameAr,
        name: product.name,
        price: price,
        quantity: 1,
        unitId: unitId,
        unitName: unitName,
        priceTypeId: state.selectedPriceTypeId,
        prices: product.prices,
        productUnitId: productUnitId,
        barcode: product.barcode,
        stock: product.stock,
        categoryName: product.categoryName,
      );

      state = state.copyWith(items: [...state.items, newItem]);
    }
  }

  /// Get price for product based on price type
  double _getPriceForProduct(POSProduct product, String? priceTypeId) {
    if (priceTypeId != null && product.prices != null) {
      return product.prices![priceTypeId] ?? product.price;
    }
    return product.price;
  }

  /// Update item quantity
  void updateQuantity(String itemId, int quantity, {String? productUnitId}) {
    if (quantity <= 0) {
      removeItem(itemId, productUnitId: productUnitId);
      return;
    }

    final index = state.items.indexWhere(
      (item) =>
          item.id == itemId &&
          (productUnitId == null || item.productUnitId == productUnitId),
    );

    if (index >= 0) {
      final item = state.items[index];
      final updatedItem = CartItem(
        id: item.id,
        productId: item.productId,
        nameAr: item.nameAr,
        name: item.name,
        price: item.price,
        quantity: quantity,
        unitId: item.unitId,
        unitName: item.unitName,
        priceTypeId: item.priceTypeId,
        prices: item.prices,
        productUnitId: item.productUnitId,
        barcode: item.barcode,
        stock: item.stock,
        categoryName: item.categoryName,
      );

      final newItems = [...state.items];
      newItems[index] = updatedItem;
      state = state.copyWith(items: newItems);
    }
  }

  /// Increment item quantity
  void incrementQuantity(String itemId) {
    final index = state.items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      updateQuantity(itemId, state.items[index].quantity + 1);
    }
  }

  /// Decrement item quantity
  void decrementQuantity(String itemId) {
    final index = state.items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      updateQuantity(itemId, state.items[index].quantity - 1);
    }
  }

  /// Update item price
  void updatePrice(String itemId, double price) {
    final index = state.items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      final item = state.items[index];
      final updatedItem = CartItem(
        id: item.id,
        productId: item.productId,
        nameAr: item.nameAr,
        name: item.name,
        price: price,
        quantity: item.quantity,
        unitId: item.unitId,
        unitName: item.unitName,
        priceTypeId: item.priceTypeId,
        prices: item.prices,
        productUnitId: item.productUnitId,
        barcode: item.barcode,
        stock: item.stock,
        categoryName: item.categoryName,
      );

      final newItems = [...state.items];
      newItems[index] = updatedItem;
      state = state.copyWith(items: newItems);
    }
  }

  /// Remove item from cart
  void removeItem(String itemId, {String? productUnitId}) {
    state = state.copyWith(
      items: state.items
          .where(
            (item) =>
                item.id != itemId ||
                (productUnitId != null && item.productUnitId != productUnitId),
          )
          .toList(),
    );
  }

  /// Clear cart
  void clearCart() {
    state = state.copyWith(
      items: [],
      discountPercent: 0,
      discountAmount: 0,
      clearCustomer: true,
    );
  }

  /// Set selected customer
  void setCustomer(String? customerId, String? customerName) {
    state = state.copyWith(
      selectedCustomerId: customerId,
      selectedCustomerName: customerName,
      clearCustomer: customerId == null,
    );
  }

  /// Set price type (updates all items)
  void setPriceType(String priceTypeId) {
    final updatedItems = state.items.map((item) {
      final newPrice = item.prices?[priceTypeId] ?? item.price;
      return CartItem(
        id: item.id,
        productId: item.productId,
        nameAr: item.nameAr,
        name: item.name,
        price: newPrice,
        quantity: item.quantity,
        unitId: item.unitId,
        unitName: item.unitName,
        priceTypeId: priceTypeId,
        prices: item.prices,
        productUnitId: item.productUnitId,
        barcode: item.barcode,
        stock: item.stock,
        categoryName: item.categoryName,
      );
    }).toList();

    state = state.copyWith(
      items: updatedItems,
      selectedPriceTypeId: priceTypeId,
    );
  }

  /// Set payment method
  void setPaymentMethod(String methodId) {
    state = state.copyWith(selectedPaymentMethodId: methodId);
  }

  /// Set discount
  void setDiscount({double? percent, double? amount}) {
    state = state.copyWith(
      discountPercent: percent ?? 0,
      discountAmount: amount ?? 0,
    );
  }

  /// Toggle tax inclusion
  void toggleTax(bool include) {
    state = state.copyWith(includeTax: include);
  }

  /// Toggle split payment mode
  void toggleSplitPayment(bool enabled) {
    state = state.copyWith(splitPaymentMode: enabled);
  }

  /// Add payment split
  void addPaymentSplit(String methodId, String methodName, double amount) {
    state = state.copyWith(
      paymentSplits: [
        ...state.paymentSplits,
        PaymentSplit(
          methodId: methodId,
          methodName: methodName,
          amount: amount,
        ),
      ],
    );
  }

  /// Update payment split
  void updatePaymentSplit(
    int index, {
    String? methodId,
    String? methodName,
    double? amount,
  }) {
    if (index >= 0 && index < state.paymentSplits.length) {
      final splits = [...state.paymentSplits];
      splits[index] = splits[index].copyWith(
        methodId: methodId,
        methodName: methodName,
        amount: amount,
      );
      state = state.copyWith(paymentSplits: splits);
    }
  }

  /// Remove payment split
  void removePaymentSplit(int index) {
    if (index >= 0 && index < state.paymentSplits.length) {
      final splits = [...state.paymentSplits];
      splits.removeAt(index);
      state = state.copyWith(paymentSplits: splits);
    }
  }

  /// Suspend current order
  void suspendOrder({String? notes}) {
    if (state.items.isEmpty) return;

    final pendingOrder = PendingOrder(
      id: _uuid.v4(),
      items: state.items,
      createdAt: DateTime.now(),
      customerName: state.selectedCustomerName,
      customerId: state.selectedCustomerId,
      notes: notes,
      priceTypeId: state.selectedPriceTypeId,
      discountPercent: state.discountPercent,
      discountAmount: state.discountAmount,
    );

    state = state.copyWith(
      pendingOrders: [...state.pendingOrders, pendingOrder],
      items: [],
      discountPercent: 0,
      discountAmount: 0,
      clearCustomer: true,
    );
  }

  /// Resume pending order
  void resumeOrder(PendingOrder order) {
    state = state.copyWith(
      items: order.items,
      selectedCustomerId: order.customerId,
      selectedCustomerName: order.customerName,
      selectedPriceTypeId: order.priceTypeId,
      discountPercent: order.discountPercent,
      discountAmount: order.discountAmount,
      pendingOrders: state.pendingOrders
          .where((o) => o.id != order.id)
          .toList(),
    );
  }

  /// Delete pending order
  void deletePendingOrder(String orderId) {
    state = state.copyWith(
      pendingOrders: state.pendingOrders.where((o) => o.id != orderId).toList(),
    );
  }
}

/// Cart state provider
final cartStateProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
