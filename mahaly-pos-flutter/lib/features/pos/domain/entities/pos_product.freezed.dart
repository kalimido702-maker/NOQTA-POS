// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

POSProduct _$POSProductFromJson(Map<String, dynamic> json) {
  return _POSProduct.fromJson(json);
}

/// @nodoc
mixin _$POSProduct {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get nameAr => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get categoryName => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  Map<String, double>? get prices => throw _privateConstructorUsedError;

  /// Serializes this POSProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of POSProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $POSProductCopyWith<POSProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $POSProductCopyWith<$Res> {
  factory $POSProductCopyWith(
    POSProduct value,
    $Res Function(POSProduct) then,
  ) = _$POSProductCopyWithImpl<$Res, POSProduct>;
  @useResult
  $Res call({
    String id,
    String name,
    String nameAr,
    double price,
    int stock,
    String? barcode,
    String? categoryId,
    String? categoryName,
    String? image,
    Map<String, double>? prices,
  });
}

/// @nodoc
class _$POSProductCopyWithImpl<$Res, $Val extends POSProduct>
    implements $POSProductCopyWith<$Res> {
  _$POSProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of POSProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nameAr = null,
    Object? price = null,
    Object? stock = null,
    Object? barcode = freezed,
    Object? categoryId = freezed,
    Object? categoryName = freezed,
    Object? image = freezed,
    Object? prices = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            nameAr: null == nameAr
                ? _value.nameAr
                : nameAr // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            stock: null == stock
                ? _value.stock
                : stock // ignore: cast_nullable_to_non_nullable
                      as int,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            prices: freezed == prices
                ? _value.prices
                : prices // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$POSProductImplCopyWith<$Res>
    implements $POSProductCopyWith<$Res> {
  factory _$$POSProductImplCopyWith(
    _$POSProductImpl value,
    $Res Function(_$POSProductImpl) then,
  ) = __$$POSProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String nameAr,
    double price,
    int stock,
    String? barcode,
    String? categoryId,
    String? categoryName,
    String? image,
    Map<String, double>? prices,
  });
}

/// @nodoc
class __$$POSProductImplCopyWithImpl<$Res>
    extends _$POSProductCopyWithImpl<$Res, _$POSProductImpl>
    implements _$$POSProductImplCopyWith<$Res> {
  __$$POSProductImplCopyWithImpl(
    _$POSProductImpl _value,
    $Res Function(_$POSProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of POSProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nameAr = null,
    Object? price = null,
    Object? stock = null,
    Object? barcode = freezed,
    Object? categoryId = freezed,
    Object? categoryName = freezed,
    Object? image = freezed,
    Object? prices = freezed,
  }) {
    return _then(
      _$POSProductImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        nameAr: null == nameAr
            ? _value.nameAr
            : nameAr // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        stock: null == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as int,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        prices: freezed == prices
            ? _value._prices
            : prices // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$POSProductImpl implements _POSProduct {
  const _$POSProductImpl({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.price,
    this.stock = 0,
    this.barcode,
    this.categoryId,
    this.categoryName,
    this.image,
    final Map<String, double>? prices,
  }) : _prices = prices;

  factory _$POSProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$POSProductImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String nameAr;
  @override
  final double price;
  @override
  @JsonKey()
  final int stock;
  @override
  final String? barcode;
  @override
  final String? categoryId;
  @override
  final String? categoryName;
  @override
  final String? image;
  final Map<String, double>? _prices;
  @override
  Map<String, double>? get prices {
    final value = _prices;
    if (value == null) return null;
    if (_prices is EqualUnmodifiableMapView) return _prices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'POSProduct(id: $id, name: $name, nameAr: $nameAr, price: $price, stock: $stock, barcode: $barcode, categoryId: $categoryId, categoryName: $categoryName, image: $image, prices: $prices)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$POSProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.image, image) || other.image == image) &&
            const DeepCollectionEquality().equals(other._prices, _prices));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    nameAr,
    price,
    stock,
    barcode,
    categoryId,
    categoryName,
    image,
    const DeepCollectionEquality().hash(_prices),
  );

  /// Create a copy of POSProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$POSProductImplCopyWith<_$POSProductImpl> get copyWith =>
      __$$POSProductImplCopyWithImpl<_$POSProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$POSProductImplToJson(this);
  }
}

abstract class _POSProduct implements POSProduct {
  const factory _POSProduct({
    required final String id,
    required final String name,
    required final String nameAr,
    required final double price,
    final int stock,
    final String? barcode,
    final String? categoryId,
    final String? categoryName,
    final String? image,
    final Map<String, double>? prices,
  }) = _$POSProductImpl;

  factory _POSProduct.fromJson(Map<String, dynamic> json) =
      _$POSProductImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get nameAr;
  @override
  double get price;
  @override
  int get stock;
  @override
  String? get barcode;
  @override
  String? get categoryId;
  @override
  String? get categoryName;
  @override
  String? get image;
  @override
  Map<String, double>? get prices;

  /// Create a copy of POSProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$POSProductImplCopyWith<_$POSProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
