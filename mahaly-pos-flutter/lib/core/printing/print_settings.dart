/// ==================== Print Settings ====================
/// Print settings entity and enums matching Electron PrintSettings.ts

import 'package:freezed_annotation/freezed_annotation.dart';

part 'print_settings.freezed.dart';
part 'print_settings.g.dart';

/// Print mode - web (browser) or native (USB/Bluetooth)
enum PrintMode { web, native }

/// Paper size for thermal printers
enum PaperKind {
  small58mm, // 58mm paper - 32 chars per line
  standard80mm, // 80mm paper - 48 chars per line
}

extension PaperKindExtension on PaperKind {
  String get displayName {
    switch (this) {
      case PaperKind.small58mm:
        return '58mm';
      case PaperKind.standard80mm:
        return '80mm';
    }
  }

  int get charsPerLine {
    switch (this) {
      case PaperKind.small58mm:
        return 32;
      case PaperKind.standard80mm:
        return 48;
    }
  }

  double get widthMm {
    switch (this) {
      case PaperKind.small58mm:
        return 58;
      case PaperKind.standard80mm:
        return 80;
    }
  }
}

/// Print settings entity
@freezed
class PrintSettings with _$PrintSettings {
  const factory PrintSettings({
    required String id,

    // Invoice printing settings
    @Default(PrintMode.web) PrintMode invoicePrintMode,
    String? invoicePrinterName,
    String? invoicePrinterVendorId,
    String? invoicePrinterProductId,
    @Default(PaperKind.standard80mm) PaperKind invoicePaperWidth,
    @Default(48) int invoiceCpl,
    @Default(true) bool invoiceHasCutter,
    String? invoiceEncoding,

    // Barcode printing settings
    @Default(PrintMode.web) PrintMode barcodePrintMode,
    String? barcodePrinterName,
    String? barcodePrinterVendorId,
    String? barcodePrinterProductId,
    @Default(PaperKind.small58mm) PaperKind barcodePaperWidth,
    @Default(32) int barcodeCpl,
    @Default(true) bool barcodeHasCutter,
    String? barcodeEncoding,

    // Timestamps
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PrintSettings;

  factory PrintSettings.fromJson(Map<String, dynamic> json) =>
      _$PrintSettingsFromJson(json);
}

/// Default print settings
const defaultPrintSettings = PrintSettings(
  id: 'default',
  invoicePrintMode: PrintMode.web,
  invoicePaperWidth: PaperKind.standard80mm,
  invoiceCpl: 48,
  invoiceHasCutter: true,
  barcodePrintMode: PrintMode.web,
  barcodePaperWidth: PaperKind.small58mm,
  barcodeCpl: 32,
  barcodeHasCutter: true,
);
