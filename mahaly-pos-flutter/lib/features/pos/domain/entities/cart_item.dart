/// Cart Item Entity - Represents a product in the shopping cart.
/// Uses Freezed for immutability and value equality.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item.freezed.dart';
part 'cart_item.g.dart';

@freezed
class CartItem with _$CartItem {
  const factory CartItem({
    /// Unique ID for this cart item (generated when added)
    required String id,

    /// Product ID reference
    required String productId,

    /// Arabic name
    required String nameAr,

    /// English name
    @Default('') String name,

    /// Current price (may vary by price type)
    required double price,

    /// Quantity in cart
    @Default(1) int quantity,

    /// Unit ID if product has multiple units
    String? unitId,

    /// Unit name for display
    String? unitName,

    /// Selected price type ID
    String? priceTypeId,

    /// All available prices by price type ID
    Map<String, double>? prices,

    /// Product unit ID for multi-unit products
    String? productUnitId,

    /// Barcode for quick scanning
    String? barcode,

    /// Stock quantity (for validation)
    @Default(0) int stock,

    /// Category name for display
    String? categoryName,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);
}

/// Extension for cart item calculations
extension CartItemX on CartItem {
  /// Total price for this item (price × quantity)
  double get total => price * quantity;

  /// Check if item is out of stock
  bool get isOutOfStock => stock <= 0;

  /// Check if stock is low
  bool get isLowStock => stock > 0 && stock <= 10;
}
