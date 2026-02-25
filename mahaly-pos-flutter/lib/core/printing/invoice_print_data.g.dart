// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_print_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoicePrintItemImpl _$$InvoicePrintItemImplFromJson(
  Map<String, dynamic> json,
) => _$InvoicePrintItemImpl(
  name: json['name'] as String,
  quantity: (json['quantity'] as num).toDouble(),
  price: (json['price'] as num).toDouble(),
  total: (json['total'] as num).toDouble(),
  unitName: json['unitName'] as String?,
  priceTypeName: json['priceTypeName'] as String?,
);

Map<String, dynamic> _$$InvoicePrintItemImplToJson(
  _$InvoicePrintItemImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'quantity': instance.quantity,
  'price': instance.price,
  'total': instance.total,
  'unitName': instance.unitName,
  'priceTypeName': instance.priceTypeName,
};

_$InvoicePrintDataImpl _$$InvoicePrintDataImplFromJson(
  Map<String, dynamic> json,
) => _$InvoicePrintDataImpl(
  storeName: json['storeName'] as String,
  storeAddress: json['storeAddress'] as String?,
  storePhone: json['storePhone'] as String?,
  taxNumber: json['taxNumber'] as String?,
  logoUrl: json['logoUrl'] as String?,
  invoiceId: json['invoiceId'] as String,
  date: json['date'] as String,
  time: json['time'] as String,
  customerName: json['customerName'] as String?,
  employeeName: json['employeeName'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => InvoicePrintItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtotal: (json['subtotal'] as num).toDouble(),
  discount: (json['discount'] as num?)?.toDouble() ?? 0,
  tax: (json['tax'] as num?)?.toDouble() ?? 0,
  total: (json['total'] as num).toDouble(),
  paidAmount: (json['paidAmount'] as num).toDouble(),
  remainingAmount: (json['remainingAmount'] as num?)?.toDouble() ?? 0,
  paymentType:
      $enumDecodeNullable(_$PaymentTypeEnumMap, json['paymentType']) ??
      PaymentType.cash,
  currency: json['currency'] as String? ?? 'جنيه',
  paymentStatus: json['paymentStatus'] as String?,
  headerText: json['headerText'] as String?,
  footerText: json['footerText'] as String? ?? 'شكراً لزيارتكم',
);

Map<String, dynamic> _$$InvoicePrintDataImplToJson(
  _$InvoicePrintDataImpl instance,
) => <String, dynamic>{
  'storeName': instance.storeName,
  'storeAddress': instance.storeAddress,
  'storePhone': instance.storePhone,
  'taxNumber': instance.taxNumber,
  'logoUrl': instance.logoUrl,
  'invoiceId': instance.invoiceId,
  'date': instance.date,
  'time': instance.time,
  'customerName': instance.customerName,
  'employeeName': instance.employeeName,
  'items': instance.items,
  'subtotal': instance.subtotal,
  'discount': instance.discount,
  'tax': instance.tax,
  'total': instance.total,
  'paidAmount': instance.paidAmount,
  'remainingAmount': instance.remainingAmount,
  'paymentType': _$PaymentTypeEnumMap[instance.paymentType]!,
  'currency': instance.currency,
  'paymentStatus': instance.paymentStatus,
  'headerText': instance.headerText,
  'footerText': instance.footerText,
};

const _$PaymentTypeEnumMap = {
  PaymentType.cash: 'cash',
  PaymentType.credit: 'credit',
  PaymentType.installment: 'installment',
};

_$PrintResultImpl _$$PrintResultImplFromJson(Map<String, dynamic> json) =>
    _$PrintResultImpl(
      success: json['success'] as bool,
      error: json['error'] as String?,
      method: json['method'] as String?,
      fallbackOccurred: json['fallbackOccurred'] as bool? ?? false,
      originalError: json['originalError'] as String?,
    );

Map<String, dynamic> _$$PrintResultImplToJson(_$PrintResultImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'error': instance.error,
      'method': instance.method,
      'fallbackOccurred': instance.fallbackOccurred,
      'originalError': instance.originalError,
    };
