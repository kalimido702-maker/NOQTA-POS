// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_print_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

InvoicePrintItem _$InvoicePrintItemFromJson(Map<String, dynamic> json) {
  return _InvoicePrintItem.fromJson(json);
}

/// @nodoc
mixin _$InvoicePrintItem {
  String get name => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;
  String? get unitName => throw _privateConstructorUsedError;
  String? get priceTypeName => throw _privateConstructorUsedError;

  /// Serializes this InvoicePrintItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoicePrintItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoicePrintItemCopyWith<InvoicePrintItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoicePrintItemCopyWith<$Res> {
  factory $InvoicePrintItemCopyWith(
    InvoicePrintItem value,
    $Res Function(InvoicePrintItem) then,
  ) = _$InvoicePrintItemCopyWithImpl<$Res, InvoicePrintItem>;
  @useResult
  $Res call({
    String name,
    double quantity,
    double price,
    double total,
    String? unitName,
    String? priceTypeName,
  });
}

/// @nodoc
class _$InvoicePrintItemCopyWithImpl<$Res, $Val extends InvoicePrintItem>
    implements $InvoicePrintItemCopyWith<$Res> {
  _$InvoicePrintItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoicePrintItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? price = null,
    Object? total = null,
    Object? unitName = freezed,
    Object? priceTypeName = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as double,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
            unitName: freezed == unitName
                ? _value.unitName
                : unitName // ignore: cast_nullable_to_non_nullable
                      as String?,
            priceTypeName: freezed == priceTypeName
                ? _value.priceTypeName
                : priceTypeName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InvoicePrintItemImplCopyWith<$Res>
    implements $InvoicePrintItemCopyWith<$Res> {
  factory _$$InvoicePrintItemImplCopyWith(
    _$InvoicePrintItemImpl value,
    $Res Function(_$InvoicePrintItemImpl) then,
  ) = __$$InvoicePrintItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    double quantity,
    double price,
    double total,
    String? unitName,
    String? priceTypeName,
  });
}

/// @nodoc
class __$$InvoicePrintItemImplCopyWithImpl<$Res>
    extends _$InvoicePrintItemCopyWithImpl<$Res, _$InvoicePrintItemImpl>
    implements _$$InvoicePrintItemImplCopyWith<$Res> {
  __$$InvoicePrintItemImplCopyWithImpl(
    _$InvoicePrintItemImpl _value,
    $Res Function(_$InvoicePrintItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InvoicePrintItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? price = null,
    Object? total = null,
    Object? unitName = freezed,
    Object? priceTypeName = freezed,
  }) {
    return _then(
      _$InvoicePrintItemImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as double,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
        unitName: freezed == unitName
            ? _value.unitName
            : unitName // ignore: cast_nullable_to_non_nullable
                  as String?,
        priceTypeName: freezed == priceTypeName
            ? _value.priceTypeName
            : priceTypeName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoicePrintItemImpl implements _InvoicePrintItem {
  const _$InvoicePrintItemImpl({
    required this.name,
    required this.quantity,
    required this.price,
    required this.total,
    this.unitName,
    this.priceTypeName,
  });

  factory _$InvoicePrintItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoicePrintItemImplFromJson(json);

  @override
  final String name;
  @override
  final double quantity;
  @override
  final double price;
  @override
  final double total;
  @override
  final String? unitName;
  @override
  final String? priceTypeName;

  @override
  String toString() {
    return 'InvoicePrintItem(name: $name, quantity: $quantity, price: $price, total: $total, unitName: $unitName, priceTypeName: $priceTypeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoicePrintItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.priceTypeName, priceTypeName) ||
                other.priceTypeName == priceTypeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    quantity,
    price,
    total,
    unitName,
    priceTypeName,
  );

  /// Create a copy of InvoicePrintItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoicePrintItemImplCopyWith<_$InvoicePrintItemImpl> get copyWith =>
      __$$InvoicePrintItemImplCopyWithImpl<_$InvoicePrintItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoicePrintItemImplToJson(this);
  }
}

abstract class _InvoicePrintItem implements InvoicePrintItem {
  const factory _InvoicePrintItem({
    required final String name,
    required final double quantity,
    required final double price,
    required final double total,
    final String? unitName,
    final String? priceTypeName,
  }) = _$InvoicePrintItemImpl;

  factory _InvoicePrintItem.fromJson(Map<String, dynamic> json) =
      _$InvoicePrintItemImpl.fromJson;

  @override
  String get name;
  @override
  double get quantity;
  @override
  double get price;
  @override
  double get total;
  @override
  String? get unitName;
  @override
  String? get priceTypeName;

  /// Create a copy of InvoicePrintItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoicePrintItemImplCopyWith<_$InvoicePrintItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InvoicePrintData _$InvoicePrintDataFromJson(Map<String, dynamic> json) {
  return _InvoicePrintData.fromJson(json);
}

/// @nodoc
mixin _$InvoicePrintData {
  // Store info
  String get storeName => throw _privateConstructorUsedError;
  String? get storeAddress => throw _privateConstructorUsedError;
  String? get storePhone => throw _privateConstructorUsedError;
  String? get taxNumber => throw _privateConstructorUsedError;
  String? get logoUrl => throw _privateConstructorUsedError; // Invoice info
  String get invoiceId => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String get time => throw _privateConstructorUsedError;
  String? get customerName => throw _privateConstructorUsedError;
  String? get employeeName => throw _privateConstructorUsedError; // Items
  List<InvoicePrintItem> get items =>
      throw _privateConstructorUsedError; // Totals
  double get subtotal => throw _privateConstructorUsedError;
  double get discount => throw _privateConstructorUsedError;
  double get tax => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;
  double get paidAmount => throw _privateConstructorUsedError;
  double get remainingAmount => throw _privateConstructorUsedError; // Payment
  PaymentType get paymentType => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError; // Status
  String? get paymentStatus =>
      throw _privateConstructorUsedError; // Header/Footer text
  String? get headerText => throw _privateConstructorUsedError;
  String get footerText => throw _privateConstructorUsedError;

  /// Serializes this InvoicePrintData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoicePrintData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoicePrintDataCopyWith<InvoicePrintData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoicePrintDataCopyWith<$Res> {
  factory $InvoicePrintDataCopyWith(
    InvoicePrintData value,
    $Res Function(InvoicePrintData) then,
  ) = _$InvoicePrintDataCopyWithImpl<$Res, InvoicePrintData>;
  @useResult
  $Res call({
    String storeName,
    String? storeAddress,
    String? storePhone,
    String? taxNumber,
    String? logoUrl,
    String invoiceId,
    String date,
    String time,
    String? customerName,
    String? employeeName,
    List<InvoicePrintItem> items,
    double subtotal,
    double discount,
    double tax,
    double total,
    double paidAmount,
    double remainingAmount,
    PaymentType paymentType,
    String currency,
    String? paymentStatus,
    String? headerText,
    String footerText,
  });
}

/// @nodoc
class _$InvoicePrintDataCopyWithImpl<$Res, $Val extends InvoicePrintData>
    implements $InvoicePrintDataCopyWith<$Res> {
  _$InvoicePrintDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoicePrintData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeName = null,
    Object? storeAddress = freezed,
    Object? storePhone = freezed,
    Object? taxNumber = freezed,
    Object? logoUrl = freezed,
    Object? invoiceId = null,
    Object? date = null,
    Object? time = null,
    Object? customerName = freezed,
    Object? employeeName = freezed,
    Object? items = null,
    Object? subtotal = null,
    Object? discount = null,
    Object? tax = null,
    Object? total = null,
    Object? paidAmount = null,
    Object? remainingAmount = null,
    Object? paymentType = null,
    Object? currency = null,
    Object? paymentStatus = freezed,
    Object? headerText = freezed,
    Object? footerText = null,
  }) {
    return _then(
      _value.copyWith(
            storeName: null == storeName
                ? _value.storeName
                : storeName // ignore: cast_nullable_to_non_nullable
                      as String,
            storeAddress: freezed == storeAddress
                ? _value.storeAddress
                : storeAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            storePhone: freezed == storePhone
                ? _value.storePhone
                : storePhone // ignore: cast_nullable_to_non_nullable
                      as String?,
            taxNumber: freezed == taxNumber
                ? _value.taxNumber
                : taxNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            logoUrl: freezed == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            invoiceId: null == invoiceId
                ? _value.invoiceId
                : invoiceId // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            time: null == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                      as String,
            customerName: freezed == customerName
                ? _value.customerName
                : customerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            employeeName: freezed == employeeName
                ? _value.employeeName
                : employeeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<InvoicePrintItem>,
            subtotal: null == subtotal
                ? _value.subtotal
                : subtotal // ignore: cast_nullable_to_non_nullable
                      as double,
            discount: null == discount
                ? _value.discount
                : discount // ignore: cast_nullable_to_non_nullable
                      as double,
            tax: null == tax
                ? _value.tax
                : tax // ignore: cast_nullable_to_non_nullable
                      as double,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
            paidAmount: null == paidAmount
                ? _value.paidAmount
                : paidAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            remainingAmount: null == remainingAmount
                ? _value.remainingAmount
                : remainingAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            paymentType: null == paymentType
                ? _value.paymentType
                : paymentType // ignore: cast_nullable_to_non_nullable
                      as PaymentType,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            paymentStatus: freezed == paymentStatus
                ? _value.paymentStatus
                : paymentStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            headerText: freezed == headerText
                ? _value.headerText
                : headerText // ignore: cast_nullable_to_non_nullable
                      as String?,
            footerText: null == footerText
                ? _value.footerText
                : footerText // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InvoicePrintDataImplCopyWith<$Res>
    implements $InvoicePrintDataCopyWith<$Res> {
  factory _$$InvoicePrintDataImplCopyWith(
    _$InvoicePrintDataImpl value,
    $Res Function(_$InvoicePrintDataImpl) then,
  ) = __$$InvoicePrintDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String storeName,
    String? storeAddress,
    String? storePhone,
    String? taxNumber,
    String? logoUrl,
    String invoiceId,
    String date,
    String time,
    String? customerName,
    String? employeeName,
    List<InvoicePrintItem> items,
    double subtotal,
    double discount,
    double tax,
    double total,
    double paidAmount,
    double remainingAmount,
    PaymentType paymentType,
    String currency,
    String? paymentStatus,
    String? headerText,
    String footerText,
  });
}

/// @nodoc
class __$$InvoicePrintDataImplCopyWithImpl<$Res>
    extends _$InvoicePrintDataCopyWithImpl<$Res, _$InvoicePrintDataImpl>
    implements _$$InvoicePrintDataImplCopyWith<$Res> {
  __$$InvoicePrintDataImplCopyWithImpl(
    _$InvoicePrintDataImpl _value,
    $Res Function(_$InvoicePrintDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InvoicePrintData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? storeName = null,
    Object? storeAddress = freezed,
    Object? storePhone = freezed,
    Object? taxNumber = freezed,
    Object? logoUrl = freezed,
    Object? invoiceId = null,
    Object? date = null,
    Object? time = null,
    Object? customerName = freezed,
    Object? employeeName = freezed,
    Object? items = null,
    Object? subtotal = null,
    Object? discount = null,
    Object? tax = null,
    Object? total = null,
    Object? paidAmount = null,
    Object? remainingAmount = null,
    Object? paymentType = null,
    Object? currency = null,
    Object? paymentStatus = freezed,
    Object? headerText = freezed,
    Object? footerText = null,
  }) {
    return _then(
      _$InvoicePrintDataImpl(
        storeName: null == storeName
            ? _value.storeName
            : storeName // ignore: cast_nullable_to_non_nullable
                  as String,
        storeAddress: freezed == storeAddress
            ? _value.storeAddress
            : storeAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        storePhone: freezed == storePhone
            ? _value.storePhone
            : storePhone // ignore: cast_nullable_to_non_nullable
                  as String?,
        taxNumber: freezed == taxNumber
            ? _value.taxNumber
            : taxNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        logoUrl: freezed == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        invoiceId: null == invoiceId
            ? _value.invoiceId
            : invoiceId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        time: null == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as String,
        customerName: freezed == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeName: freezed == employeeName
            ? _value.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<InvoicePrintItem>,
        subtotal: null == subtotal
            ? _value.subtotal
            : subtotal // ignore: cast_nullable_to_non_nullable
                  as double,
        discount: null == discount
            ? _value.discount
            : discount // ignore: cast_nullable_to_non_nullable
                  as double,
        tax: null == tax
            ? _value.tax
            : tax // ignore: cast_nullable_to_non_nullable
                  as double,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
        paidAmount: null == paidAmount
            ? _value.paidAmount
            : paidAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        remainingAmount: null == remainingAmount
            ? _value.remainingAmount
            : remainingAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        paymentType: null == paymentType
            ? _value.paymentType
            : paymentType // ignore: cast_nullable_to_non_nullable
                  as PaymentType,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        paymentStatus: freezed == paymentStatus
            ? _value.paymentStatus
            : paymentStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        headerText: freezed == headerText
            ? _value.headerText
            : headerText // ignore: cast_nullable_to_non_nullable
                  as String?,
        footerText: null == footerText
            ? _value.footerText
            : footerText // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoicePrintDataImpl implements _InvoicePrintData {
  const _$InvoicePrintDataImpl({
    required this.storeName,
    this.storeAddress,
    this.storePhone,
    this.taxNumber,
    this.logoUrl,
    required this.invoiceId,
    required this.date,
    required this.time,
    this.customerName,
    this.employeeName,
    required final List<InvoicePrintItem> items,
    required this.subtotal,
    this.discount = 0,
    this.tax = 0,
    required this.total,
    required this.paidAmount,
    this.remainingAmount = 0,
    this.paymentType = PaymentType.cash,
    this.currency = 'جنيه',
    this.paymentStatus,
    this.headerText,
    this.footerText = 'شكراً لزيارتكم',
  }) : _items = items;

  factory _$InvoicePrintDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoicePrintDataImplFromJson(json);

  // Store info
  @override
  final String storeName;
  @override
  final String? storeAddress;
  @override
  final String? storePhone;
  @override
  final String? taxNumber;
  @override
  final String? logoUrl;
  // Invoice info
  @override
  final String invoiceId;
  @override
  final String date;
  @override
  final String time;
  @override
  final String? customerName;
  @override
  final String? employeeName;
  // Items
  final List<InvoicePrintItem> _items;
  // Items
  @override
  List<InvoicePrintItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  // Totals
  @override
  final double subtotal;
  @override
  @JsonKey()
  final double discount;
  @override
  @JsonKey()
  final double tax;
  @override
  final double total;
  @override
  final double paidAmount;
  @override
  @JsonKey()
  final double remainingAmount;
  // Payment
  @override
  @JsonKey()
  final PaymentType paymentType;
  @override
  @JsonKey()
  final String currency;
  // Status
  @override
  final String? paymentStatus;
  // Header/Footer text
  @override
  final String? headerText;
  @override
  @JsonKey()
  final String footerText;

  @override
  String toString() {
    return 'InvoicePrintData(storeName: $storeName, storeAddress: $storeAddress, storePhone: $storePhone, taxNumber: $taxNumber, logoUrl: $logoUrl, invoiceId: $invoiceId, date: $date, time: $time, customerName: $customerName, employeeName: $employeeName, items: $items, subtotal: $subtotal, discount: $discount, tax: $tax, total: $total, paidAmount: $paidAmount, remainingAmount: $remainingAmount, paymentType: $paymentType, currency: $currency, paymentStatus: $paymentStatus, headerText: $headerText, footerText: $footerText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoicePrintDataImpl &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName) &&
            (identical(other.storeAddress, storeAddress) ||
                other.storeAddress == storeAddress) &&
            (identical(other.storePhone, storePhone) ||
                other.storePhone == storePhone) &&
            (identical(other.taxNumber, taxNumber) ||
                other.taxNumber == taxNumber) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.invoiceId, invoiceId) ||
                other.invoiceId == invoiceId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discount, discount) ||
                other.discount == discount) &&
            (identical(other.tax, tax) || other.tax == tax) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.remainingAmount, remainingAmount) ||
                other.remainingAmount == remainingAmount) &&
            (identical(other.paymentType, paymentType) ||
                other.paymentType == paymentType) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.headerText, headerText) ||
                other.headerText == headerText) &&
            (identical(other.footerText, footerText) ||
                other.footerText == footerText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    storeName,
    storeAddress,
    storePhone,
    taxNumber,
    logoUrl,
    invoiceId,
    date,
    time,
    customerName,
    employeeName,
    const DeepCollectionEquality().hash(_items),
    subtotal,
    discount,
    tax,
    total,
    paidAmount,
    remainingAmount,
    paymentType,
    currency,
    paymentStatus,
    headerText,
    footerText,
  ]);

  /// Create a copy of InvoicePrintData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoicePrintDataImplCopyWith<_$InvoicePrintDataImpl> get copyWith =>
      __$$InvoicePrintDataImplCopyWithImpl<_$InvoicePrintDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoicePrintDataImplToJson(this);
  }
}

abstract class _InvoicePrintData implements InvoicePrintData {
  const factory _InvoicePrintData({
    required final String storeName,
    final String? storeAddress,
    final String? storePhone,
    final String? taxNumber,
    final String? logoUrl,
    required final String invoiceId,
    required final String date,
    required final String time,
    final String? customerName,
    final String? employeeName,
    required final List<InvoicePrintItem> items,
    required final double subtotal,
    final double discount,
    final double tax,
    required final double total,
    required final double paidAmount,
    final double remainingAmount,
    final PaymentType paymentType,
    final String currency,
    final String? paymentStatus,
    final String? headerText,
    final String footerText,
  }) = _$InvoicePrintDataImpl;

  factory _InvoicePrintData.fromJson(Map<String, dynamic> json) =
      _$InvoicePrintDataImpl.fromJson;

  // Store info
  @override
  String get storeName;
  @override
  String? get storeAddress;
  @override
  String? get storePhone;
  @override
  String? get taxNumber;
  @override
  String? get logoUrl; // Invoice info
  @override
  String get invoiceId;
  @override
  String get date;
  @override
  String get time;
  @override
  String? get customerName;
  @override
  String? get employeeName; // Items
  @override
  List<InvoicePrintItem> get items; // Totals
  @override
  double get subtotal;
  @override
  double get discount;
  @override
  double get tax;
  @override
  double get total;
  @override
  double get paidAmount;
  @override
  double get remainingAmount; // Payment
  @override
  PaymentType get paymentType;
  @override
  String get currency; // Status
  @override
  String? get paymentStatus; // Header/Footer text
  @override
  String? get headerText;
  @override
  String get footerText;

  /// Create a copy of InvoicePrintData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoicePrintDataImplCopyWith<_$InvoicePrintDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrintResult _$PrintResultFromJson(Map<String, dynamic> json) {
  return _PrintResult.fromJson(json);
}

/// @nodoc
mixin _$PrintResult {
  bool get success => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get method => throw _privateConstructorUsedError; // 'web' or 'native'
  bool get fallbackOccurred => throw _privateConstructorUsedError;
  String? get originalError => throw _privateConstructorUsedError;

  /// Serializes this PrintResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintResultCopyWith<PrintResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintResultCopyWith<$Res> {
  factory $PrintResultCopyWith(
    PrintResult value,
    $Res Function(PrintResult) then,
  ) = _$PrintResultCopyWithImpl<$Res, PrintResult>;
  @useResult
  $Res call({
    bool success,
    String? error,
    String? method,
    bool fallbackOccurred,
    String? originalError,
  });
}

/// @nodoc
class _$PrintResultCopyWithImpl<$Res, $Val extends PrintResult>
    implements $PrintResultCopyWith<$Res> {
  _$PrintResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? error = freezed,
    Object? method = freezed,
    Object? fallbackOccurred = null,
    Object? originalError = freezed,
  }) {
    return _then(
      _value.copyWith(
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            method: freezed == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String?,
            fallbackOccurred: null == fallbackOccurred
                ? _value.fallbackOccurred
                : fallbackOccurred // ignore: cast_nullable_to_non_nullable
                      as bool,
            originalError: freezed == originalError
                ? _value.originalError
                : originalError // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintResultImplCopyWith<$Res>
    implements $PrintResultCopyWith<$Res> {
  factory _$$PrintResultImplCopyWith(
    _$PrintResultImpl value,
    $Res Function(_$PrintResultImpl) then,
  ) = __$$PrintResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool success,
    String? error,
    String? method,
    bool fallbackOccurred,
    String? originalError,
  });
}

/// @nodoc
class __$$PrintResultImplCopyWithImpl<$Res>
    extends _$PrintResultCopyWithImpl<$Res, _$PrintResultImpl>
    implements _$$PrintResultImplCopyWith<$Res> {
  __$$PrintResultImplCopyWithImpl(
    _$PrintResultImpl _value,
    $Res Function(_$PrintResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? error = freezed,
    Object? method = freezed,
    Object? fallbackOccurred = null,
    Object? originalError = freezed,
  }) {
    return _then(
      _$PrintResultImpl(
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        method: freezed == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String?,
        fallbackOccurred: null == fallbackOccurred
            ? _value.fallbackOccurred
            : fallbackOccurred // ignore: cast_nullable_to_non_nullable
                  as bool,
        originalError: freezed == originalError
            ? _value.originalError
            : originalError // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintResultImpl implements _PrintResult {
  const _$PrintResultImpl({
    required this.success,
    this.error,
    this.method,
    this.fallbackOccurred = false,
    this.originalError,
  });

  factory _$PrintResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintResultImplFromJson(json);

  @override
  final bool success;
  @override
  final String? error;
  @override
  final String? method;
  // 'web' or 'native'
  @override
  @JsonKey()
  final bool fallbackOccurred;
  @override
  final String? originalError;

  @override
  String toString() {
    return 'PrintResult(success: $success, error: $error, method: $method, fallbackOccurred: $fallbackOccurred, originalError: $originalError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintResultImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.fallbackOccurred, fallbackOccurred) ||
                other.fallbackOccurred == fallbackOccurred) &&
            (identical(other.originalError, originalError) ||
                other.originalError == originalError));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    success,
    error,
    method,
    fallbackOccurred,
    originalError,
  );

  /// Create a copy of PrintResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintResultImplCopyWith<_$PrintResultImpl> get copyWith =>
      __$$PrintResultImplCopyWithImpl<_$PrintResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintResultImplToJson(this);
  }
}

abstract class _PrintResult implements PrintResult {
  const factory _PrintResult({
    required final bool success,
    final String? error,
    final String? method,
    final bool fallbackOccurred,
    final String? originalError,
  }) = _$PrintResultImpl;

  factory _PrintResult.fromJson(Map<String, dynamic> json) =
      _$PrintResultImpl.fromJson;

  @override
  bool get success;
  @override
  String? get error;
  @override
  String? get method; // 'web' or 'native'
  @override
  bool get fallbackOccurred;
  @override
  String? get originalError;

  /// Create a copy of PrintResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintResultImplCopyWith<_$PrintResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
