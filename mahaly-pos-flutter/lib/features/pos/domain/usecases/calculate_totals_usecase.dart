/// Calculate Totals Use Case - Calculates cart totals with tax and discount.

import '../entities/cart_item.dart';

/// Totals result
class CartTotals {
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double total;
  final int itemCount;

  const CartTotals({
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.total,
    required this.itemCount,
  });

  /// Change amount (paid - total)
  double changeAmount(double paidAmount) => paidAmount - total;
}

class CalculateTotalsUseCase {
  /// Calculate all totals for cart
  ///
  /// [items] - Cart items
  /// [taxRate] - Tax rate as percentage (e.g., 14 for 14%)
  /// [discountPercent] - Discount percentage (0-100)
  /// [discountAmount] - Fixed discount amount
  /// [includeTax] - Whether prices include tax
  CartTotals call({
    required List<CartItem> items,
    required double taxRate,
    double discountPercent = 0,
    double discountAmount = 0,
    bool includeTax = true,
  }) {
    // Calculate subtotal
    final subtotal = items.fold<double>(0, (sum, item) => sum + item.total);

    // Calculate item count
    final itemCount = items.fold<int>(0, (sum, item) => sum + item.quantity);

    // Calculate discount
    double discount = discountAmount;
    if (discountPercent > 0) {
      discount = subtotal * (discountPercent / 100);
    }

    // Calculate tax
    final taxableAmount = subtotal - discount;
    final taxAmount = includeTax
        ? taxableAmount *
              (taxRate / (100 + taxRate)) // Extract tax from price
        : taxableAmount * (taxRate / 100); // Add tax to price

    // Calculate total
    final total = includeTax
        ? taxableAmount // Tax already included
        : taxableAmount + taxAmount; // Add tax

    return CartTotals(
      subtotal: subtotal,
      taxAmount: taxAmount,
      discountAmount: discount,
      total: total,
      itemCount: itemCount,
    );
  }
}
