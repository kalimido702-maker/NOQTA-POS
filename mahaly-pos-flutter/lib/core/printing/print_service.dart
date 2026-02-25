/// ==================== Print Service ====================
/// Unified print service for invoices and barcodes.
/// Matches Electron printService.ts structure.
///
/// Supports:
/// - Web printing (browser print dialog)
/// - Native printing (thermal via printing package)

import 'package:flutter/foundation.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../logging/logger_service.dart';
import 'invoice_print_data.dart';
import 'print_settings.dart';
import 'receipt_generator.dart';

/// Print Service - handles all printing operations
class PrintService {
  final AppDatabase _db;

  PrintService(this._db);

  /// Get current print settings from database
  Future<PrintSettings> getPrintSettings() async {
    try {
      final result = await _db.select(_db.printSettingsTable).get();

      if (result.isNotEmpty) {
        final entity = result.first;
        return PrintSettings(
          id: entity.id,
          invoicePrintMode: entity.invoicePrintMode == 'native'
              ? PrintMode.native
              : PrintMode.web,
          invoicePrinterName: entity.printerName,
          invoicePaperWidth: entity.paperSize == '58mm'
              ? PaperKind.small58mm
              : PaperKind.standard80mm,
          invoiceCpl: entity.charactersPerLine,
          invoiceHasCutter: true,
          barcodePrintMode: entity.barcodePrintMode == 'native'
              ? PrintMode.native
              : PrintMode.web,
          barcodePaperWidth: PaperKind.small58mm,
          barcodeCpl: 32,
          barcodeHasCutter: true,
        );
      }
    } catch (e) {
      AppLogger.error('Failed to get print settings', error: e);
    }

    return defaultPrintSettings;
  }

  /// Print invoice receipt
  Future<PrintResult> printInvoice({
    required InvoicePrintData data,
    required ReceiptStrings strings,
  }) async {
    final settings = await getPrintSettings();

    if (settings.invoicePrintMode == PrintMode.native && !kIsWeb) {
      final result = await _printInvoiceNative(data, strings, settings);
      if (result.success) {
        return result;
      }

      // Fallback to web if native fails
      AppLogger.warning(
        'Native print failed, falling back to web: ${result.error}',
      );
      final webResult = await _printInvoiceWeb(data, strings, settings);
      return PrintResult(
        success: webResult.success,
        error: webResult.error,
        method: 'web',
        fallbackOccurred: true,
        originalError: result.error,
      );
    }

    return _printInvoiceWeb(data, strings, settings);
  }

  /// Print invoice using native thermal printer
  Future<PrintResult> _printInvoiceNative(
    InvoicePrintData data,
    ReceiptStrings strings,
    PrintSettings settings,
  ) async {
    try {
      // Generate PDF for printing
      final doc = pw.Document();

      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(
            settings.invoicePaperWidth.widthMm * PdfPageFormat.mm,
            double.infinity,
            marginAll: 2 * PdfPageFormat.mm,
          ),
          build: (context) => _buildPdfReceipt(data, strings),
        ),
      );

      final bytes = await doc.save();

      // Print to first available printer
      final printers = await Printing.listPrinters();
      if (printers.isEmpty) {
        return const PrintResult(
          success: false,
          error: 'No printers available',
          method: 'native',
        );
      }

      final printer = printers.first;
      final result = await Printing.directPrintPdf(
        printer: printer,
        onLayout: (_) => bytes,
      );

      AppLogger.info('Print result: $result');

      return PrintResult(success: result, method: 'native');
    } catch (e, stackTrace) {
      AppLogger.error('Native print failed', error: e, stackTrace: stackTrace);
      return PrintResult(success: false, error: e.toString(), method: 'native');
    }
  }

  /// Print invoice using web (browser print dialog)
  Future<PrintResult> _printInvoiceWeb(
    InvoicePrintData data,
    ReceiptStrings strings,
    PrintSettings settings,
  ) async {
    try {
      // Generate PDF and show print dialog
      final doc = pw.Document();

      doc.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(
            settings.invoicePaperWidth.widthMm * PdfPageFormat.mm,
            double.infinity,
            marginAll: 2 * PdfPageFormat.mm,
          ),
          build: (context) => _buildPdfReceipt(data, strings),
        ),
      );

      await Printing.layoutPdf(
        onLayout: (_) => doc.save(),
        name: 'Invoice_${data.invoiceId}',
      );

      return const PrintResult(success: true, method: 'web');
    } catch (e, stackTrace) {
      AppLogger.error('Web print failed', error: e, stackTrace: stackTrace);
      return PrintResult(success: false, error: e.toString(), method: 'web');
    }
  }

  /// Build PDF receipt content
  pw.Widget _buildPdfReceipt(InvoicePrintData data, ReceiptStrings strings) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        // Store Header
        pw.Center(
          child: pw.Text(
            data.storeName,
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
        ),
        if (data.storeAddress != null)
          pw.Center(
            child: pw.Text(
              data.storeAddress!,
              style: const pw.TextStyle(fontSize: 10),
            ),
          ),
        if (data.storePhone != null)
          pw.Center(
            child: pw.Text(
              '${strings.phone}: ${data.storePhone}',
              style: const pw.TextStyle(fontSize: 10),
            ),
          ),
        if (data.taxNumber != null)
          pw.Center(
            child: pw.Text(
              '${strings.taxNumber}: ${data.taxNumber}',
              style: const pw.TextStyle(fontSize: 10),
            ),
          ),

        pw.Divider(),

        // Invoice Info
        _buildPdfRow(strings.invoiceNumber, data.invoiceId),
        _buildPdfRow(strings.date, data.date),
        _buildPdfRow(strings.time, data.time),
        if (data.customerName != null)
          _buildPdfRow(strings.customer, data.customerName!),
        if (data.employeeName != null)
          _buildPdfRow(strings.seller, data.employeeName!),

        pw.Divider(),

        // Items Header
        pw.Row(
          children: [
            pw.Expanded(
              flex: 4,
              child: pw.Text(
                strings.item,
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ),
            pw.Expanded(
              flex: 2,
              child: pw.Text(
                strings.quantity,
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Expanded(
              flex: 2,
              child: pw.Text(
                strings.price,
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Expanded(
              flex: 2,
              child: pw.Text(
                strings.total,
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
                textAlign: pw.TextAlign.left,
              ),
            ),
          ],
        ),

        pw.Divider(),

        // Items
        ...data.items.map(
          (item) => pw.Row(
            children: [
              pw.Expanded(
                flex: 4,
                child: pw.Text(
                  item.name,
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ),
              pw.Expanded(
                flex: 2,
                child: pw.Text(
                  '${item.quantity}',
                  style: const pw.TextStyle(fontSize: 10),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 2,
                child: pw.Text(
                  item.price.toStringAsFixed(2),
                  style: const pw.TextStyle(fontSize: 10),
                  textAlign: pw.TextAlign.center,
                ),
              ),
              pw.Expanded(
                flex: 2,
                child: pw.Text(
                  item.total.toStringAsFixed(2),
                  style: const pw.TextStyle(fontSize: 10),
                  textAlign: pw.TextAlign.left,
                ),
              ),
            ],
          ),
        ),

        pw.Divider(),

        // Totals
        _buildPdfRow(
          strings.subtotal,
          '${data.subtotal.toStringAsFixed(2)} ${strings.currency}',
        ),
        if (data.discount > 0)
          _buildPdfRow(
            strings.discount,
            '-${data.discount.toStringAsFixed(2)} ${strings.currency}',
          ),
        if (data.tax > 0)
          _buildPdfRow(
            strings.tax,
            '${data.tax.toStringAsFixed(2)} ${strings.currency}',
          ),

        pw.Divider(thickness: 2),

        _buildPdfRow(
          strings.grandTotal,
          '${data.total.toStringAsFixed(2)} ${strings.currency}',
          bold: true,
        ),

        pw.Divider(),

        // Payment Info
        _buildPdfRow(
          strings.paidAmount,
          '${data.paidAmount.toStringAsFixed(2)} ${strings.currency}',
        ),
        if (data.remainingAmount > 0)
          _buildPdfRow(
            strings.remainingAmount,
            '${data.remainingAmount.toStringAsFixed(2)} ${strings.currency}',
          ),
        if (data.paidAmount > data.total)
          _buildPdfRow(
            strings.changeAmount,
            '${(data.paidAmount - data.total).toStringAsFixed(2)} ${strings.currency}',
          ),

        pw.Divider(thickness: 2),

        // Footer
        pw.Center(
          child: pw.Text(
            strings.thankYou,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
          ),
        ),
        pw.Center(
          child: pw.Text(
            strings.visitAgain,
            style: const pw.TextStyle(fontSize: 10),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildPdfRow(String label, String value, {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            '$label:',
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  /// Get list of available printers
  Future<List<Printer>> getAvailablePrinters() async {
    try {
      return await Printing.listPrinters();
    } catch (e) {
      AppLogger.error('Failed to list printers', error: e);
      return [];
    }
  }

  /// Check if any printer is available
  Future<bool> hasPrinter() async {
    final printers = await getAvailablePrinters();
    return printers.isNotEmpty;
  }
}

/// Provider for PrintService
final printServiceProvider = Provider<PrintService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return PrintService(db);
});

/// Provider for print settings
final printSettingsProvider = FutureProvider<PrintSettings>((ref) async {
  final service = ref.watch(printServiceProvider);
  return service.getPrintSettings();
});

/// Provider for available printers
final availablePrintersProvider = FutureProvider<List<Printer>>((ref) async {
  final service = ref.watch(printServiceProvider);
  return service.getAvailablePrinters();
});
