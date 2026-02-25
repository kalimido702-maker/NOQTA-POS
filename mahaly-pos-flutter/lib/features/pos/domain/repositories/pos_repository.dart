/// POS Repository - Abstract interface for POS operations.
/// Defines contract for data access layer.

import '../../../../core/network/api_result.dart';
import '../entities/cart_item.dart';
import '../entities/pending_order.dart';
import '../entities/pos_product.dart';

/// POS Data bundle for initial load
class POSData {
  final List<POSProduct> products;
  final List<ProductCategory> categories;
  final List<Customer> customers;
  final List<PriceType> priceTypes;
  final List<PaymentMethod> paymentMethods;
  final List<Promotion> promotions;

  const POSData({
    required this.products,
    required this.categories,
    required this.customers,
    required this.priceTypes,
    required this.paymentMethods,
    required this.promotions,
  });
}

/// Simple data classes (will be replaced with proper entities later)
class ProductCategory {
  final String id;
  final String nameAr;
  final String name;
  final bool active;

  const ProductCategory({
    required this.id,
    required this.nameAr,
    required this.name,
    this.active = true,
  });
}

class Customer {
  final String id;
  final String name;
  final String? phone;
  final String? address;
  final double creditBalance;

  const Customer({
    required this.id,
    required this.name,
    this.phone,
    this.address,
    this.creditBalance = 0,
  });
}

class PriceType {
  final String id;
  final String name;
  final bool isDefault;
  final int displayOrder;

  const PriceType({
    required this.id,
    required this.name,
    this.isDefault = false,
    this.displayOrder = 0,
  });
}

class PaymentMethod {
  final String id;
  final String name;
  final String type; // cash, card, bank
  final bool isActive;
  final bool isDefault;

  const PaymentMethod({
    required this.id,
    required this.name,
    required this.type,
    this.isActive = true,
    this.isDefault = false,
  });
}

class Promotion {
  final String id;
  final String name;
  final String type; // percentage, fixed, buyXgetY
  final double value;
  final DateTime startDate;
  final DateTime endDate;
  final bool active;

  const Promotion({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.startDate,
    required this.endDate,
    this.active = true,
  });
}

/// Invoice entity for saving sales
class Invoice {
  final String id;
  final String? customerId;
  final String? customerName;
  final List<CartItem> items;
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double total;
  final double paidAmount;
  final String paymentMethodId;
  final String? paymentType; // cash, credit, installment
  final String? priceTypeId;
  final String? shiftId;
  final String? userId;
  final DateTime createdAt;
  final String? notes;

  const Invoice({
    required this.id,
    this.customerId,
    this.customerName,
    required this.items,
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.total,
    required this.paidAmount,
    required this.paymentMethodId,
    this.paymentType,
    this.priceTypeId,
    this.shiftId,
    this.userId,
    required this.createdAt,
    this.notes,
  });
}

/// Abstract POS Repository
abstract class POSRepository {
  /// Load all POS data
  Future<ApiResult<POSData>> loadPOSData();

  /// Save invoice to database
  Future<ApiResult<Invoice>> saveInvoice(Invoice invoice);

  /// Get pending orders from local storage
  Future<List<PendingOrder>> getPendingOrders();

  /// Save pending order
  Future<void> savePendingOrder(PendingOrder order);

  /// Delete pending order
  Future<void> deletePendingOrder(String orderId);

  /// Update product stock after sale
  Future<ApiResult<void>> updateStock(String productId, int quantitySold);
}
