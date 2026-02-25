// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CartItem _$CartItemFromJson(Map<String, dynamic> json) {
  return _CartItem.fromJson(json);
}

/// @nodoc
mixin _$CartItem {
  /// Unique ID for this cart item (generated when added)
  String get id => throw _privateConstructorUsedError;

  /// Product ID reference
  String get productId => throw _privateConstructorUsedError;

  /// Arabic name
  String get nameAr => throw _privateConstructorUsedError;

  /// English name
  String get name => throw _privateConstructorUsedError;

  /// Current price (may vary by price type)
  double get price => throw _privateConstructorUsedError;

  /// Quantity in cart
  int get quantity => throw _privateConstructorUsedError;

  /// Unit ID if product has multiple units
  String? get unitId => throw _privateConstructorUsedError;

  /// Unit name for display
  String? get unitName => throw _privateConstructorUsedError;

  /// Selected price type ID
  String? get priceTypeId => throw _privateConstructorUsedError;

  /// All available prices by price type ID
  Map<String, double>? get prices => throw _privateConstructorUsedError;

  /// Product unit ID for multi-unit products
  String? get productUnitId => throw _privateConstructorUsedError;

  /// Barcode for quick scanning
  String? get barcode => throw _privateConstructorUsedError;

  /// Stock quantity (for validation)
  int get stock => throw _privateConstructorUsedError;

  /// Category name for display
  String? get categoryName => throw _privateConstructorUsedError;

  /// Serializes this CartItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CartItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CartItemCopyWith<CartItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartItemCopyWith<$Res> {
  factory $CartItemCopyWith(CartItem value, $Res Function(CartItem) then) =
      _$CartItemCopyWithImpl<$Res, CartItem>;
  @useResult
  $Res call({
    String id,
    String productId,
    String nameAr,
    String name,
    double price,
    int quantity,
    String? unitId,
    String? unitName,
    String? priceTypeId,
    Map<String, double>? prices,
    String? productUnitId,
    String? barcode,
    int stock,
    String? categoryName,
  });
}

/// @nodoc
class _$CartItemCopyWithImpl<$Res, $Val extends CartItem>
    implements $CartItemCopyWith<$Res> {
  _$CartItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CartItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? nameAr = null,
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
    Object? unitId = freezed,
    Object? unitName = freezed,
    Object? priceTypeId = freezed,
    Object? prices = freezed,
    Object? productUnitId = freezed,
    Object? barcode = freezed,
    Object? stock = null,
    Object? categoryName = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            productId: null == productId
                ? _value.productId
                : productId // ignore: cast_nullable_to_non_nullable
                      as String,
            nameAr: null == nameAr
                ? _value.nameAr
                : nameAr // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            unitId: freezed == unitId
                ? _value.unitId
                : unitId // ignore: cast_nullable_to_non_nullable
                      as String?,
            unitName: freezed == unitName
                ? _value.unitName
                : unitName // ignore: cast_nullable_to_non_nullable
                      as String?,
            priceTypeId: freezed == priceTypeId
                ? _value.priceTypeId
                : priceTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            prices: freezed == prices
                ? _value.prices
                : prices // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>?,
            productUnitId: freezed == productUnitId
                ? _value.productUnitId
                : productUnitId // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            stock: null == stock
                ? _value.stock
                : stock // ignore: cast_nullable_to_non_nullable
                      as int,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CartItemImplCopyWith<$Res>
    implements $CartItemCopyWith<$Res> {
  factory _$$CartItemImplCopyWith(
    _$CartItemImpl value,
    $Res Function(_$CartItemImpl) then,
  ) = __$$CartItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String productId,
    String nameAr,
    String name,
    double price,
    int quantity,
    String? unitId,
    String? unitName,
    String? priceTypeId,
    Map<String, double>? prices,
    String? productUnitId,
    String? barcode,
    int stock,
    String? categoryName,
  });
}

/// @nodoc
class __$$CartItemImplCopyWithImpl<$Res>
    extends _$CartItemCopyWithImpl<$Res, _$CartItemImpl>
    implements _$$CartItemImplCopyWith<$Res> {
  __$$CartItemImplCopyWithImpl(
    _$CartItemImpl _value,
    $Res Function(_$CartItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CartItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? nameAr = null,
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
    Object? unitId = freezed,
    Object? unitName = freezed,
    Object? priceTypeId = freezed,
    Object? prices = freezed,
    Object? productUnitId = freezed,
    Object? barcode = freezed,
    Object? stock = null,
    Object? categoryName = freezed,
  }) {
    return _then(
      _$CartItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        productId: null == productId
            ? _value.productId
            : productId // ignore: cast_nullable_to_non_nullable
                  as String,
        nameAr: null == nameAr
            ? _value.nameAr
            : nameAr // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        unitId: freezed == unitId
            ? _value.unitId
            : unitId // ignore: cast_nullable_to_non_nullable
                  as String?,
        unitName: freezed == unitName
            ? _value.unitName
            : unitName // ignore: cast_nullable_to_non_nullable
                  as String?,
        priceTypeId: freezed == priceTypeId
            ? _value.priceTypeId
            : priceTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        prices: freezed == prices
            ? _value._prices
            : prices // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>?,
        productUnitId: freezed == productUnitId
            ? _value.productUnitId
            : productUnitId // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        stock: null == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as int,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CartItemImpl implements _CartItem {
  const _$CartItemImpl({
    required this.id,
    required this.productId,
    required this.nameAr,
    this.name = '',
    required this.price,
    this.quantity = 1,
    this.unitId,
    this.unitName,
    this.priceTypeId,
    final Map<String, double>? prices,
    this.productUnitId,
    this.barcode,
    this.stock = 0,
    this.categoryName,
  }) : _prices = prices;

  factory _$CartItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartItemImplFromJson(json);

  /// Unique ID for this cart item (generated when added)
  @override
  final String id;

  /// Product ID reference
  @override
  final String productId;

  /// Arabic name
  @override
  final String nameAr;

  /// English name
  @override
  @JsonKey()
  final String name;

  /// Current price (may vary by price type)
  @override
  final double price;

  /// Quantity in cart
  @override
  @JsonKey()
  final int quantity;

  /// Unit ID if product has multiple units
  @override
  final String? unitId;

  /// Unit name for display
  @override
  final String? unitName;

  /// Selected price type ID
  @override
  final String? priceTypeId;

  /// All available prices by price type ID
  final Map<String, double>? _prices;

  /// All available prices by price type ID
  @override
  Map<String, double>? get prices {
    final value = _prices;
    if (value == null) return null;
    if (_prices is EqualUnmodifiableMapView) return _prices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  /// Product unit ID for multi-unit products
  @override
  final String? productUnitId;

  /// Barcode for quick scanning
  @override
  final String? barcode;

  /// Stock quantity (for validation)
  @override
  @JsonKey()
  final int stock;

  /// Category name for display
  @override
  final String? categoryName;

  @override
  String toString() {
    return 'CartItem(id: $id, productId: $productId, nameAr: $nameAr, name: $name, price: $price, quantity: $quantity, unitId: $unitId, unitName: $unitName, priceTypeId: $priceTypeId, prices: $prices, productUnitId: $productUnitId, barcode: $barcode, stock: $stock, categoryName: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitId, unitId) || other.unitId == unitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.priceTypeId, priceTypeId) ||
                other.priceTypeId == priceTypeId) &&
            const DeepCollectionEquality().equals(other._prices, _prices) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    productId,
    nameAr,
    name,
    price,
    quantity,
    unitId,
    unitName,
    priceTypeId,
    const DeepCollectionEquality().hash(_prices),
    productUnitId,
    barcode,
    stock,
    categoryName,
  );

  /// Create a copy of CartItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CartItemImplCopyWith<_$CartItemImpl> get copyWith =>
      __$$CartItemImplCopyWithImpl<_$CartItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartItemImplToJson(this);
  }
}

abstract class _CartItem implements CartItem {
  const factory _CartItem({
    required final String id,
    required final String productId,
    required final String nameAr,
    final String name,
    required final double price,
    final int quantity,
    final String? unitId,
    final String? unitName,
    final String? priceTypeId,
    final Map<String, double>? prices,
    final String? productUnitId,
    final String? barcode,
    final int stock,
    final String? categoryName,
  }) = _$CartItemImpl;

  factory _CartItem.fromJson(Map<String, dynamic> json) =
      _$CartItemImpl.fromJson;

  /// Unique ID for this cart item (generated when added)
  @override
  String get id;

  /// Product ID reference
  @override
  String get productId;

  /// Arabic name
  @override
  String get nameAr;

  /// English name
  @override
  String get name;

  /// Current price (may vary by price type)
  @override
  double get price;

  /// Quantity in cart
  @override
  int get quantity;

  /// Unit ID if product has multiple units
  @override
  String? get unitId;

  /// Unit name for display
  @override
  String? get unitName;

  /// Selected price type ID
  @override
  String? get priceTypeId;

  /// All available prices by price type ID
  @override
  Map<String, double>? get prices;

  /// Product unit ID for multi-unit products
  @override
  String? get productUnitId;

  /// Barcode for quick scanning
  @override
  String? get barcode;

  /// Stock quantity (for validation)
  @override
  int get stock;

  /// Category name for display
  @override
  String? get categoryName;

  /// Create a copy of CartItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CartItemImplCopyWith<_$CartItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
