/// ==================== Receipt Generator ====================
/// Generates HTML receipt for thermal printing.
///
/// IMPORTANT: This class does NOT contain hardcoded Arabic strings.
/// All text is passed from the calling widget which uses l10n.
///
/// Matches Electron invoiceReceiptGenerator.ts structure.

import '../constants/dimensions.dart';
import 'invoice_print_data.dart';

/// Localized strings for receipt generation
/// Must be populated from l10n before generating receipt
class ReceiptStrings {
  final String invoiceNumber;
  final String date;
  final String time;
  final String customer;
  final String seller;
  final String phone;
  final String taxNumber;
  final String item;
  final String quantity;
  final String price;
  final String total;
  final String subtotal;
  final String discount;
  final String tax;
  final String grandTotal;
  final String paidAmount;
  final String remainingAmount;
  final String changeAmount;
  final String invoiceCash;
  final String invoiceCredit;
  final String invoiceInstallment;
  final String thankYou;
  final String visitAgain;
  final String currency;
  final String priceType;

  const ReceiptStrings({
    required this.invoiceNumber,
    required this.date,
    required this.time,
    required this.customer,
    required this.seller,
    required this.phone,
    required this.taxNumber,
    required this.item,
    required this.quantity,
    required this.price,
    required this.total,
    required this.subtotal,
    required this.discount,
    required this.tax,
    required this.grandTotal,
    required this.paidAmount,
    required this.remainingAmount,
    required this.changeAmount,
    required this.invoiceCash,
    required this.invoiceCredit,
    required this.invoiceInstallment,
    required this.thankYou,
    required this.visitAgain,
    required this.currency,
    required this.priceType,
  });
}

class ReceiptGenerator {
  ReceiptGenerator._();

  /// Generate thermal receipt HTML for invoice
  /// All strings come from [strings] parameter (from l10n)
  static String generate({
    required InvoicePrintData data,
    required ReceiptStrings strings,
  }) {
    final invoiceTypeText = _getInvoiceTypeText(data.paymentType, strings);

    return '''
<!DOCTYPE html>
<html dir="rtl">
<head>
  <meta charset="UTF-8">
  <style>
    ${_generateStyles()}
  </style>
</head>
<body>
  ${_buildLogo(data)}
  ${_buildHeader(data, strings)}
  <div class="divider-solid"></div>
  <div class="center bold large">$invoiceTypeText</div>
  <div class="divider"></div>
  ${_buildInvoiceInfo(data, strings)}
  <div class="divider-solid"></div>
  ${_buildItemsTable(data, strings)}
  <div class="divider-solid"></div>
  ${_buildTotals(data, strings)}
  <div class="divider-solid"></div>
  ${_buildPaymentInfo(data, strings)}
  <div class="divider-double"></div>
  ${_buildFooter(strings)}
  <div style="height: 20px;"></div>
</body>
</html>
''';
  }

  static String _getInvoiceTypeText(PaymentType type, ReceiptStrings strings) {
    switch (type) {
      case PaymentType.cash:
        return strings.invoiceCash;
      case PaymentType.credit:
        return strings.invoiceCredit;
      case PaymentType.installment:
        return strings.invoiceInstallment;
    }
  }

  static String _generateStyles() {
    return '''
    @page { 
      margin: 0; 
      size: ${AppDimensions.receiptWidth80mm}px auto; 
    }
    
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }
    
    body { 
      margin: 0; 
      padding: ${AppDimensions.paddingS}px;
      font-family: 'Courier New', monospace;
      font-size: 11px;
      width: ${AppDimensions.receiptWidth80mm}px;
      color: #000;
      background: #fff;
      direction: rtl;
    }
    
    .center { text-align: center; }
    .right { text-align: right; }
    .left { text-align: left; }
    .bold { font-weight: bold; }
    .large { font-size: 14px; }
    .xlarge { font-size: 16px; }
    
    .logo {
      text-align: center;
      margin-bottom: ${AppDimensions.paddingS}px;
    }
    
    .logo img {
      max-width: 120px;
      max-height: 60px;
    }
    
    .header {
      text-align: center;
      margin-bottom: ${AppDimensions.spacingM}px;
    }
    
    .header .store-name {
      font-size: 16px;
      font-weight: bold;
      margin-bottom: ${AppDimensions.spacingXS}px;
    }
    
    .header .store-info {
      font-size: 10px;
      line-height: 1.4;
    }
    
    .divider {
      border-top: 1px dashed #000;
      margin: ${AppDimensions.paddingS}px 0;
    }
    
    .divider-solid {
      border-top: 1px solid #000;
      margin: ${AppDimensions.paddingS}px 0;
    }
    
    .divider-double {
      border-top: 3px double #000;
      margin: ${AppDimensions.paddingS}px 0;
    }
    
    .invoice-info {
      margin: ${AppDimensions.paddingS}px 0;
      font-size: 10px;
    }
    
    .invoice-info .row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 3px;
    }
    
    .items-table {
      width: 100%;
      border-collapse: collapse;
      margin: ${AppDimensions.paddingS}px 0;
      font-size: 10px;
    }
    
    .items-table th {
      border-bottom: 1px solid #000;
      padding: ${AppDimensions.spacingXS}px 2px;
      text-align: center;
      font-weight: bold;
    }
    
    .items-table td {
      padding: ${AppDimensions.spacingXS}px 2px;
      text-align: center;
    }
    
    .items-table .item-name {
      text-align: right;
    }
    
    .items-table .item-total {
      text-align: left;
    }
    
    .totals {
      margin: ${AppDimensions.paddingS}px 0;
      font-size: 11px;
    }
    
    .totals .row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 3px;
    }
    
    .totals .total-row {
      font-size: 13px;
      font-weight: bold;
      margin-top: ${AppDimensions.spacingXS}px;
      padding-top: ${AppDimensions.spacingXS}px;
      border-top: 1px solid #000;
    }
    
    .payment-info {
      margin: ${AppDimensions.paddingS}px 0;
      font-size: 10px;
    }
    
    .payment-info .row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 3px;
    }
    
    .footer {
      text-align: center;
      margin-top: ${AppDimensions.spacingM}px;
      font-size: 10px;
    }
    
    @media print {
      body { 
        padding: ${AppDimensions.paddingS}px;
      }
    }
    ''';
  }

  static String _buildLogo(InvoicePrintData data) {
    if (data.logoUrl != null && data.logoUrl!.isNotEmpty) {
      return '''
      <div class="logo">
        <img src="${data.logoUrl}" alt="Logo">
      </div>
      ''';
    }
    return '';
  }

  static String _buildHeader(InvoicePrintData data, ReceiptStrings strings) {
    final buffer = StringBuffer();
    buffer.writeln('<div class="header">');
    buffer.writeln('<div class="store-name">${data.storeName}</div>');

    if (data.storeAddress != null && data.storeAddress!.isNotEmpty) {
      buffer.writeln('<div class="store-info">${data.storeAddress}</div>');
    }
    if (data.storePhone != null && data.storePhone!.isNotEmpty) {
      buffer.writeln(
        '<div class="store-info">${strings.phone}: ${data.storePhone}</div>',
      );
    }
    if (data.taxNumber != null && data.taxNumber!.isNotEmpty) {
      buffer.writeln(
        '<div class="store-info">${strings.taxNumber}: ${data.taxNumber}</div>',
      );
    }
    if (data.headerText != null && data.headerText!.isNotEmpty) {
      buffer.writeln('<div class="store-info">${data.headerText}</div>');
    }

    buffer.writeln('</div>');
    return buffer.toString();
  }

  static String _buildInvoiceInfo(
    InvoicePrintData data,
    ReceiptStrings strings,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('<div class="invoice-info">');

    buffer.writeln('''
    <div class="row">
      <span>${strings.invoiceNumber}:</span>
      <span class="bold">${data.invoiceId}</span>
    </div>
    ''');

    buffer.writeln('''
    <div class="row">
      <span>${strings.date}:</span>
      <span>${data.date}</span>
    </div>
    ''');

    buffer.writeln('''
    <div class="row">
      <span>${strings.time}:</span>
      <span>${data.time}</span>
    </div>
    ''');

    if (data.customerName != null && data.customerName!.isNotEmpty) {
      buffer.writeln('''
      <div class="row">
        <span>${strings.customer}:</span>
        <span class="bold">${data.customerName}</span>
      </div>
      ''');
    }

    if (data.employeeName != null && data.employeeName!.isNotEmpty) {
      buffer.writeln('''
      <div class="row">
        <span>${strings.seller}:</span>
        <span>${data.employeeName}</span>
      </div>
      ''');
    }

    buffer.writeln('</div>');
    return buffer.toString();
  }

  static String _buildItemsTable(
    InvoicePrintData data,
    ReceiptStrings strings,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('<table class="items-table">');
    buffer.writeln('<thead>');
    buffer.writeln('<tr>');
    buffer.writeln('<th style="width: 40%;">${strings.item}</th>');
    buffer.writeln('<th style="width: 15%;">${strings.quantity}</th>');
    buffer.writeln('<th style="width: 20%;">${strings.price}</th>');
    buffer.writeln('<th style="width: 25%;">${strings.total}</th>');
    buffer.writeln('</tr>');
    buffer.writeln('</thead>');
    buffer.writeln('<tbody>');

    for (final item in data.items) {
      buffer.writeln('''
      <tr>
        <td class="item-name">${item.name}</td>
        <td>${item.quantity}${item.unitName != null ? ' ${item.unitName}' : ''}</td>
        <td>${item.price.toStringAsFixed(2)}</td>
        <td class="item-total">${item.total.toStringAsFixed(2)}</td>
      </tr>
      ''');

      if (item.priceTypeName != null) {
        buffer.writeln('''
        <tr>
          <td colspan="4" class="item-name" style="font-size: 9px;">
            ${strings.priceType}: ${item.priceTypeName}
          </td>
        </tr>
        ''');
      }
    }

    buffer.writeln('</tbody>');
    buffer.writeln('</table>');
    return buffer.toString();
  }

  static String _buildTotals(InvoicePrintData data, ReceiptStrings strings) {
    final buffer = StringBuffer();
    buffer.writeln('<div class="totals">');

    buffer.writeln('''
    <div class="row">
      <span>${strings.subtotal}:</span>
      <span>${data.subtotal.toStringAsFixed(2)} ${strings.currency}</span>
    </div>
    ''');

    if (data.discount > 0) {
      buffer.writeln('''
      <div class="row">
        <span>${strings.discount}:</span>
        <span>-${data.discount.toStringAsFixed(2)} ${strings.currency}</span>
      </div>
      ''');
    }

    if (data.tax > 0) {
      buffer.writeln('''
      <div class="row">
        <span>${strings.tax}:</span>
        <span>${data.tax.toStringAsFixed(2)} ${strings.currency}</span>
      </div>
      ''');
    }

    buffer.writeln('''
    <div class="row total-row">
      <span>${strings.grandTotal}:</span>
      <span>${data.total.toStringAsFixed(2)} ${strings.currency}</span>
    </div>
    ''');

    buffer.writeln('</div>');
    return buffer.toString();
  }

  static String _buildPaymentInfo(
    InvoicePrintData data,
    ReceiptStrings strings,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('<div class="payment-info">');

    buffer.writeln('''
    <div class="row">
      <span>${strings.paidAmount}:</span>
      <span class="bold">${data.paidAmount.toStringAsFixed(2)} ${strings.currency}</span>
    </div>
    ''');

    if (data.remainingAmount > 0) {
      buffer.writeln('''
      <div class="row">
        <span>${strings.remainingAmount}:</span>
        <span class="bold">${data.remainingAmount.toStringAsFixed(2)} ${strings.currency}</span>
      </div>
      ''');
    } else if (data.paidAmount > data.total) {
      final change = data.paidAmount - data.total;
      buffer.writeln('''
      <div class="row">
        <span>${strings.changeAmount}:</span>
        <span class="bold">${change.toStringAsFixed(2)} ${strings.currency}</span>
      </div>
      ''');
    }

    buffer.writeln('</div>');
    return buffer.toString();
  }

  static String _buildFooter(ReceiptStrings strings) {
    return '''
    <div class="footer">
      <div class="bold">${strings.thankYou}</div>
      <div style="margin-top: 4px;">${strings.visitAgain}</div>
    </div>
    ''';
  }
}
