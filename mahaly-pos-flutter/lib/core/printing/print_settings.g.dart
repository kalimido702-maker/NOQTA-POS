// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrintSettingsImpl _$$PrintSettingsImplFromJson(Map<String, dynamic> json) =>
    _$PrintSettingsImpl(
      id: json['id'] as String,
      invoicePrintMode:
          $enumDecodeNullable(_$PrintModeEnumMap, json['invoicePrintMode']) ??
          PrintMode.web,
      invoicePrinterName: json['invoicePrinterName'] as String?,
      invoicePrinterVendorId: json['invoicePrinterVendorId'] as String?,
      invoicePrinterProductId: json['invoicePrinterProductId'] as String?,
      invoicePaperWidth:
          $enumDecodeNullable(_$PaperKindEnumMap, json['invoicePaperWidth']) ??
          PaperKind.standard80mm,
      invoiceCpl: (json['invoiceCpl'] as num?)?.toInt() ?? 48,
      invoiceHasCutter: json['invoiceHasCutter'] as bool? ?? true,
      invoiceEncoding: json['invoiceEncoding'] as String?,
      barcodePrintMode:
          $enumDecodeNullable(_$PrintModeEnumMap, json['barcodePrintMode']) ??
          PrintMode.web,
      barcodePrinterName: json['barcodePrinterName'] as String?,
      barcodePrinterVendorId: json['barcodePrinterVendorId'] as String?,
      barcodePrinterProductId: json['barcodePrinterProductId'] as String?,
      barcodePaperWidth:
          $enumDecodeNullable(_$PaperKindEnumMap, json['barcodePaperWidth']) ??
          PaperKind.small58mm,
      barcodeCpl: (json['barcodeCpl'] as num?)?.toInt() ?? 32,
      barcodeHasCutter: json['barcodeHasCutter'] as bool? ?? true,
      barcodeEncoding: json['barcodeEncoding'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$PrintSettingsImplToJson(_$PrintSettingsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoicePrintMode': _$PrintModeEnumMap[instance.invoicePrintMode]!,
      'invoicePrinterName': instance.invoicePrinterName,
      'invoicePrinterVendorId': instance.invoicePrinterVendorId,
      'invoicePrinterProductId': instance.invoicePrinterProductId,
      'invoicePaperWidth': _$PaperKindEnumMap[instance.invoicePaperWidth]!,
      'invoiceCpl': instance.invoiceCpl,
      'invoiceHasCutter': instance.invoiceHasCutter,
      'invoiceEncoding': instance.invoiceEncoding,
      'barcodePrintMode': _$PrintModeEnumMap[instance.barcodePrintMode]!,
      'barcodePrinterName': instance.barcodePrinterName,
      'barcodePrinterVendorId': instance.barcodePrinterVendorId,
      'barcodePrinterProductId': instance.barcodePrinterProductId,
      'barcodePaperWidth': _$PaperKindEnumMap[instance.barcodePaperWidth]!,
      'barcodeCpl': instance.barcodeCpl,
      'barcodeHasCutter': instance.barcodeHasCutter,
      'barcodeEncoding': instance.barcodeEncoding,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$PrintModeEnumMap = {PrintMode.web: 'web', PrintMode.native: 'native'};

const _$PaperKindEnumMap = {
  PaperKind.small58mm: 'small58mm',
  PaperKind.standard80mm: 'standard80mm',
};
