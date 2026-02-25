/// Save Invoice Use Case - Creates and saves invoice to database.

import 'package:uuid/uuid.dart';

import '../../../../core/network/api_result.dart';
import '../entities/cart_item.dart';
import '../repositories/pos_repository.dart';

class SaveInvoiceUseCase {
  final POSRepository _repository;
  final _uuid = const Uuid();

  SaveInvoiceUseCase(this._repository);

  /// Save invoice with all cart items
  Future<ApiResult<Invoice>> call({
    required List<CartItem> items,
    required double subtotal,
    required double taxAmount,
    required double discountAmount,
    required double total,
    required double paidAmount,
    required String paymentMethodId,
    String? customerId,
    String? customerName,
    String? paymentType,
    String? priceTypeId,
    String? shiftId,
    String? userId,
    String? notes,
  }) async {
    // Create invoice
    final invoice = Invoice(
      id: _uuid.v4(),
      customerId: customerId,
      customerName: customerName,
      items: items,
      subtotal: subtotal,
      taxAmount: taxAmount,
      discountAmount: discountAmount,
      total: total,
      paidAmount: paidAmount,
      paymentMethodId: paymentMethodId,
      paymentType: paymentType,
      priceTypeId: priceTypeId,
      shiftId: shiftId,
      userId: userId,
      createdAt: DateTime.now(),
      notes: notes,
    );

    // Save to database
    final result = await _repository.saveInvoice(invoice);

    // Update stock for all items
    if (result.isRight()) {
      for (final item in items) {
        await _repository.updateStock(item.productId, item.quantity);
      }
    }

    return result;
  }
}
