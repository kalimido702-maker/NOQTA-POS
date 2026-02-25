/// POS Service - Business logic for POS operations.
/// Handles invoice saving, stock updates, shift integration.

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/cart_item.dart';

/// Invoice data transfer object
class InvoiceDTO {
  final String? customerId;
  final String userId;
  final String shiftId;
  final double subtotal;
  final double discountAmount;
  final double discountPercentage;
  final double taxAmount;
  final double total;
  final double paidAmount;
  final String paymentStatus; // paid, partial, unpaid
  final String paymentMethodId;
  final List<CartItem> items;
  final String? notes;

  InvoiceDTO({
    required this.customerId,
    required this.userId,
    required this.shiftId,
    required this.subtotal,
    required this.discountAmount,
    required this.discountPercentage,
    required this.taxAmount,
    required this.total,
    required this.paidAmount,
    required this.paymentStatus,
    required this.paymentMethodId,
    required this.items,
    this.notes,
  });
}

/// Result of saving invoice
class SaveInvoiceResult {
  final bool success;
  final String? invoiceId;
  final String? error;

  SaveInvoiceResult.success(this.invoiceId) : success = true, error = null;
  SaveInvoiceResult.failure(this.error) : success = false, invoiceId = null;
}

/// POS Service - handles all POS business logic
class POSService {
  final AppDatabase _db;
  final _uuid = const Uuid();

  POSService(this._db);

  /// Validate that a shift is open
  Future<ShiftEntity?> getOpenShift() async {
    return await _db.shiftsDao.getOpenShift();
  }

  /// Generate next invoice number
  Future<String> _generateInvoiceNumber() async {
    final allInvoices = await _db.invoicesDao.getAllInvoices();
    int maxNumber = 0;
    for (final inv in allInvoices) {
      final num = int.tryParse(inv.invoiceNumber ?? '0') ?? 0;
      if (num > maxNumber) maxNumber = num;
    }
    return (maxNumber + 1).toString().padLeft(6, '0');
  }

  /// Save invoice with all items and update stock
  Future<SaveInvoiceResult> saveInvoice(InvoiceDTO dto) async {
    try {
      // Validate shift
      final shift = await getOpenShift();
      if (shift == null) {
        return SaveInvoiceResult.failure('لا توجد وردية مفتوحة');
      }

      // Validate items
      if (dto.items.isEmpty) {
        return SaveInvoiceResult.failure('لا توجد منتجات في السلة');
      }

      // Generate IDs
      final invoiceId = _uuid.v4();
      final invoiceNumber = await _generateInvoiceNumber();

      // Create invoice
      final invoiceCompanion = InvoicesCompanion.insert(
        id: invoiceId,
        invoiceNumber: Value(invoiceNumber),
        customerId: Value(dto.customerId),
        userId: dto.userId,
        shiftId: Value(dto.shiftId),
        subtotal: Value(dto.subtotal),
        discountAmount: Value(dto.discountAmount),
        discountPercentage: Value(dto.discountPercentage),
        taxAmount: Value(dto.taxAmount),
        total: Value(dto.total),
        paidAmount: Value(dto.paidAmount),
        changeAmount: Value(
          dto.paidAmount - dto.total > 0 ? dto.paidAmount - dto.total : 0,
        ),
        paymentStatus: Value(dto.paymentStatus),
        notes: Value(dto.notes),
      );

      await _db.invoicesDao.insertInvoice(invoiceCompanion);

      // Create invoice items
      final itemsCompanions = dto.items.map((item) {
        return InvoiceItemsCompanion.insert(
          id: _uuid.v4(),
          invoiceId: invoiceId,
          productId: item.productId,
          productName: item.nameAr,
          unitId: Value(item.unitId),
          unitName: Value(item.unitName),
          quantity: Value(item.quantity.toDouble()),
          price: Value(item.price),
          total: Value(item.total),
        );
      }).toList();

      await _db.invoicesDao.insertInvoiceItems(itemsCompanions);

      // Update product stock
      for (final item in dto.items) {
        await _updateProductStock(item.productId, item.quantity);
      }

      // Update shift totals
      await _updateShiftSales(dto.shiftId, dto.total, dto.paidAmount);

      // Update customer balance if credit sale
      if (dto.customerId != null && dto.paymentStatus != 'paid') {
        final remaining = dto.total - dto.paidAmount;
        if (remaining > 0) {
          await _updateCustomerBalance(dto.customerId!, remaining);
        }
      }

      // Record payment if any
      if (dto.paidAmount > 0) {
        await _recordPayment(
          invoiceId: invoiceId,
          customerId: dto.customerId,
          paymentMethodId: dto.paymentMethodId,
          amount: dto.paidAmount,
          userId: dto.userId,
          shiftId: dto.shiftId,
        );
      }

      return SaveInvoiceResult.success(invoiceId);
    } catch (e) {
      return SaveInvoiceResult.failure(e.toString());
    }
  }

  /// Deduct sold quantity from product stock
  Future<void> _updateProductStock(String productId, int quantity) async {
    final product = await _db.productsDao.getProductById(productId);
    if (product != null) {
      final newStock = (product.minStock - quantity).clamp(0, double.infinity);
      await (_db.update(_db.products)..where((p) => p.id.equals(productId)))
          .write(ProductsCompanion(minStock: Value(newStock.toInt())));
    }
  }

  /// Update shift sales totals
  Future<void> _updateShiftSales(
    String shiftId,
    double total,
    double paidAmount,
  ) async {
    final shift = await _db.shiftsDao.getShiftById(shiftId);
    if (shift != null) {
      await (_db.update(_db.shifts)..where((s) => s.id.equals(shiftId))).write(
        ShiftsCompanion(
          totalSales: Value(shift.totalSales + total),
          invoiceCount: Value(shift.invoiceCount + 1),
        ),
      );
    }
  }

  /// Update customer credit balance
  Future<void> _updateCustomerBalance(String customerId, double amount) async {
    final customer = await _db.customersDao.getCustomerById(customerId);
    if (customer != null) {
      await _db.customersDao.updateBalance(
        customerId,
        customer.balance + amount,
      );
    }
  }

  /// Record payment transaction
  Future<void> _recordPayment({
    required String invoiceId,
    required String? customerId,
    required String paymentMethodId,
    required double amount,
    required String userId,
    required String shiftId,
  }) async {
    // Get payment method name
    final methods = await _db.select(_db.paymentMethods).get();
    final method = methods.where((m) => m.id == paymentMethodId).firstOrNull;

    await _db.invoicesDao.insertPayment(
      PaymentsCompanion.insert(
        id: _uuid.v4(),
        invoiceId: Value(invoiceId),
        customerId: Value(customerId),
        paymentMethodId: paymentMethodId,
        paymentMethodName: Value(method?.name),
        amount: amount,
        userId: userId,
        shiftId: Value(shiftId),
      ),
    );
  }
}

/// POS Service Provider
final posServiceProvider = Provider<POSService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return POSService(db);
});

/// Open Shift Provider - watches for active shift
final openShiftProvider = FutureProvider<ShiftEntity?>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return await db.shiftsDao.getOpenShift();
});
