/// Pending Order Entity - Represents a suspended/saved order.
/// Used for "Hold" functionality to save cart and resume later.

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart_item.dart';

part 'pending_order.freezed.dart';
part 'pending_order.g.dart';

@freezed
class PendingOrder with _$PendingOrder {
  const factory PendingOrder({
    /// Unique ID for this pending order
    required String id,

    /// Cart items at time of suspension
    required List<CartItem> items,

    /// When the order was suspended
    required DateTime createdAt,

    /// Customer name (if selected)
    String? customerName,

    /// Customer ID (if selected)
    String? customerId,

    /// Notes added by cashier
    String? notes,

    /// Selected price type ID
    String? priceTypeId,

    /// Discount percent applied
    @Default(0) double discountPercent,

    /// Discount amount applied
    @Default(0) double discountAmount,
  }) = _PendingOrder;

  factory PendingOrder.fromJson(Map<String, dynamic> json) =>
      _$PendingOrderFromJson(json);
}

/// Extension for pending order calculations
extension PendingOrderX on PendingOrder {
  /// Total number of items
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Subtotal before discount
  double get subtotal => items.fold(0, (sum, item) => sum + item.total);

  /// Display label for the order
  String get displayLabel => customerName ?? 'طلب #${id.substring(0, 8)}';
}
