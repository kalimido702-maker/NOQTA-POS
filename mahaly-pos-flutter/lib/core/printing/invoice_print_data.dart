/// ==================== Invoice Print Data ====================
/// Data structures for invoice printing matching Electron InvoicePrintData

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_print_data.freezed.dart';
part 'invoice_print_data.g.dart';

/// Payment type for invoice
enum PaymentType { cash, credit, installment }

extension PaymentTypeExtension on PaymentType {
  String get arabicName {
    switch (this) {
      case PaymentType.cash:
        return 'نقدية';
      case PaymentType.credit:
        return 'آجلة';
      case PaymentType.installment:
        return 'تقسيط';
    }
  }
}

/// Item in invoice for printing
@freezed
class InvoicePrintItem with _$InvoicePrintItem {
  const factory InvoicePrintItem({
    required String name,
    required double quantity,
    required double price,
    required double total,
    String? unitName,
    String? priceTypeName,
  }) = _InvoicePrintItem;

  factory InvoicePrintItem.fromJson(Map<String, dynamic> json) =>
      _$InvoicePrintItemFromJson(json);
}

/// Complete invoice data for printing
@freezed
class InvoicePrintData with _$InvoicePrintData {
  const factory InvoicePrintData({
    // Store info
    required String storeName,
    String? storeAddress,
    String? storePhone,
    String? taxNumber,
    String? logoUrl,

    // Invoice info
    required String invoiceId,
    required String date,
    required String time,
    String? customerName,
    String? employeeName,

    // Items
    required List<InvoicePrintItem> items,

    // Totals
    required double subtotal,
    @Default(0) double discount,
    @Default(0) double tax,
    required double total,
    required double paidAmount,
    @Default(0) double remainingAmount,

    // Payment
    @Default(PaymentType.cash) PaymentType paymentType,
    @Default('جنيه') String currency,

    // Status
    String? paymentStatus,

    // Header/Footer text
    String? headerText,
    @Default('شكراً لزيارتكم') String footerText,
  }) = _InvoicePrintData;

  factory InvoicePrintData.fromJson(Map<String, dynamic> json) =>
      _$InvoicePrintDataFromJson(json);
}

/// Result of print operation
@freezed
class PrintResult with _$PrintResult {
  const factory PrintResult({
    required bool success,
    String? error,
    String? method, // 'web' or 'native'
    @Default(false) bool fallbackOccurred,
    String? originalError,
  }) = _PrintResult;

  factory PrintResult.fromJson(Map<String, dynamic> json) =>
      _$PrintResultFromJson(json);
}
