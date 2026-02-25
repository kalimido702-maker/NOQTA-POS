// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Product _$ProductFromJson(Map<String, dynamic> json) {
  return _Product.fromJson(json);
}

/// @nodoc
mixin _$Product {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;
  String? get sku => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get unitId => throw _privateConstructorUsedError;
  double get costPrice => throw _privateConstructorUsedError;
  double get salePrice => throw _privateConstructorUsedError;
  double? get wholesalePrice => throw _privateConstructorUsedError;
  double? get minPrice => throw _privateConstructorUsedError;
  double get taxRate => throw _privateConstructorUsedError;
  bool get isTaxIncluded => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  int get minStock => throw _privateConstructorUsedError;
  bool get trackStock => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError; // Sync fields
  String get syncStatus => throw _privateConstructorUsedError;
  DateTime? get lastSyncedAt => throw _privateConstructorUsedError;

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductCopyWith<Product> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) then) =
      _$ProductCopyWithImpl<$Res, Product>;
  @useResult
  $Res call({
    String id,
    String name,
    String? barcode,
    String? sku,
    String? categoryId,
    String? unitId,
    double costPrice,
    double salePrice,
    double? wholesalePrice,
    double? minPrice,
    double taxRate,
    bool isTaxIncluded,
    String? description,
    String? image,
    int minStock,
    bool trackStock,
    bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String syncStatus,
    DateTime? lastSyncedAt,
  });
}

/// @nodoc
class _$ProductCopyWithImpl<$Res, $Val extends Product>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? barcode = freezed,
    Object? sku = freezed,
    Object? categoryId = freezed,
    Object? unitId = freezed,
    Object? costPrice = null,
    Object? salePrice = null,
    Object? wholesalePrice = freezed,
    Object? minPrice = freezed,
    Object? taxRate = null,
    Object? isTaxIncluded = null,
    Object? description = freezed,
    Object? image = freezed,
    Object? minStock = null,
    Object? trackStock = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? syncStatus = null,
    Object? lastSyncedAt = freezed,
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
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            sku: freezed == sku
                ? _value.sku
                : sku // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            unitId: freezed == unitId
                ? _value.unitId
                : unitId // ignore: cast_nullable_to_non_nullable
                      as String?,
            costPrice: null == costPrice
                ? _value.costPrice
                : costPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            salePrice: null == salePrice
                ? _value.salePrice
                : salePrice // ignore: cast_nullable_to_non_nullable
                      as double,
            wholesalePrice: freezed == wholesalePrice
                ? _value.wholesalePrice
                : wholesalePrice // ignore: cast_nullable_to_non_nullable
                      as double?,
            minPrice: freezed == minPrice
                ? _value.minPrice
                : minPrice // ignore: cast_nullable_to_non_nullable
                      as double?,
            taxRate: null == taxRate
                ? _value.taxRate
                : taxRate // ignore: cast_nullable_to_non_nullable
                      as double,
            isTaxIncluded: null == isTaxIncluded
                ? _value.isTaxIncluded
                : isTaxIncluded // ignore: cast_nullable_to_non_nullable
                      as bool,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            minStock: null == minStock
                ? _value.minStock
                : minStock // ignore: cast_nullable_to_non_nullable
                      as int,
            trackStock: null == trackStock
                ? _value.trackStock
                : trackStock // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            lastSyncedAt: freezed == lastSyncedAt
                ? _value.lastSyncedAt
                : lastSyncedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductImplCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$$ProductImplCopyWith(
    _$ProductImpl value,
    $Res Function(_$ProductImpl) then,
  ) = __$$ProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? barcode,
    String? sku,
    String? categoryId,
    String? unitId,
    double costPrice,
    double salePrice,
    double? wholesalePrice,
    double? minPrice,
    double taxRate,
    bool isTaxIncluded,
    String? description,
    String? image,
    int minStock,
    bool trackStock,
    bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String syncStatus,
    DateTime? lastSyncedAt,
  });
}

/// @nodoc
class __$$ProductImplCopyWithImpl<$Res>
    extends _$ProductCopyWithImpl<$Res, _$ProductImpl>
    implements _$$ProductImplCopyWith<$Res> {
  __$$ProductImplCopyWithImpl(
    _$ProductImpl _value,
    $Res Function(_$ProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? barcode = freezed,
    Object? sku = freezed,
    Object? categoryId = freezed,
    Object? unitId = freezed,
    Object? costPrice = null,
    Object? salePrice = null,
    Object? wholesalePrice = freezed,
    Object? minPrice = freezed,
    Object? taxRate = null,
    Object? isTaxIncluded = null,
    Object? description = freezed,
    Object? image = freezed,
    Object? minStock = null,
    Object? trackStock = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? syncStatus = null,
    Object? lastSyncedAt = freezed,
  }) {
    return _then(
      _$ProductImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        sku: freezed == sku
            ? _value.sku
            : sku // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        unitId: freezed == unitId
            ? _value.unitId
            : unitId // ignore: cast_nullable_to_non_nullable
                  as String?,
        costPrice: null == costPrice
            ? _value.costPrice
            : costPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        salePrice: null == salePrice
            ? _value.salePrice
            : salePrice // ignore: cast_nullable_to_non_nullable
                  as double,
        wholesalePrice: freezed == wholesalePrice
            ? _value.wholesalePrice
            : wholesalePrice // ignore: cast_nullable_to_non_nullable
                  as double?,
        minPrice: freezed == minPrice
            ? _value.minPrice
            : minPrice // ignore: cast_nullable_to_non_nullable
                  as double?,
        taxRate: null == taxRate
            ? _value.taxRate
            : taxRate // ignore: cast_nullable_to_non_nullable
                  as double,
        isTaxIncluded: null == isTaxIncluded
            ? _value.isTaxIncluded
            : isTaxIncluded // ignore: cast_nullable_to_non_nullable
                  as bool,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        minStock: null == minStock
            ? _value.minStock
            : minStock // ignore: cast_nullable_to_non_nullable
                  as int,
        trackStock: null == trackStock
            ? _value.trackStock
            : trackStock // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        lastSyncedAt: freezed == lastSyncedAt
            ? _value.lastSyncedAt
            : lastSyncedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImpl implements _Product {
  const _$ProductImpl({
    required this.id,
    required this.name,
    this.barcode,
    this.sku,
    this.categoryId,
    this.unitId,
    this.costPrice = 0.0,
    this.salePrice = 0.0,
    this.wholesalePrice,
    this.minPrice,
    this.taxRate = 0.0,
    this.isTaxIncluded = false,
    this.description,
    this.image,
    this.minStock = 0,
    this.trackStock = true,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    this.syncStatus = 'pending',
    this.lastSyncedAt,
  });

  factory _$ProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? barcode;
  @override
  final String? sku;
  @override
  final String? categoryId;
  @override
  final String? unitId;
  @override
  @JsonKey()
  final double costPrice;
  @override
  @JsonKey()
  final double salePrice;
  @override
  final double? wholesalePrice;
  @override
  final double? minPrice;
  @override
  @JsonKey()
  final double taxRate;
  @override
  @JsonKey()
  final bool isTaxIncluded;
  @override
  final String? description;
  @override
  final String? image;
  @override
  @JsonKey()
  final int minStock;
  @override
  @JsonKey()
  final bool trackStock;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  // Sync fields
  @override
  @JsonKey()
  final String syncStatus;
  @override
  final DateTime? lastSyncedAt;

  @override
  String toString() {
    return 'Product(id: $id, name: $name, barcode: $barcode, sku: $sku, categoryId: $categoryId, unitId: $unitId, costPrice: $costPrice, salePrice: $salePrice, wholesalePrice: $wholesalePrice, minPrice: $minPrice, taxRate: $taxRate, isTaxIncluded: $isTaxIncluded, description: $description, image: $image, minStock: $minStock, trackStock: $trackStock, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, lastSyncedAt: $lastSyncedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.unitId, unitId) || other.unitId == unitId) &&
            (identical(other.costPrice, costPrice) ||
                other.costPrice == costPrice) &&
            (identical(other.salePrice, salePrice) ||
                other.salePrice == salePrice) &&
            (identical(other.wholesalePrice, wholesalePrice) ||
                other.wholesalePrice == wholesalePrice) &&
            (identical(other.minPrice, minPrice) ||
                other.minPrice == minPrice) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.isTaxIncluded, isTaxIncluded) ||
                other.isTaxIncluded == isTaxIncluded) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.minStock, minStock) ||
                other.minStock == minStock) &&
            (identical(other.trackStock, trackStock) ||
                other.trackStock == trackStock) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus) &&
            (identical(other.lastSyncedAt, lastSyncedAt) ||
                other.lastSyncedAt == lastSyncedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    barcode,
    sku,
    categoryId,
    unitId,
    costPrice,
    salePrice,
    wholesalePrice,
    minPrice,
    taxRate,
    isTaxIncluded,
    description,
    image,
    minStock,
    trackStock,
    isActive,
    createdAt,
    updatedAt,
    syncStatus,
    lastSyncedAt,
  ]);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      __$$ProductImplCopyWithImpl<_$ProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImplToJson(this);
  }
}

abstract class _Product implements Product {
  const factory _Product({
    required final String id,
    required final String name,
    final String? barcode,
    final String? sku,
    final String? categoryId,
    final String? unitId,
    final double costPrice,
    final double salePrice,
    final double? wholesalePrice,
    final double? minPrice,
    final double taxRate,
    final bool isTaxIncluded,
    final String? description,
    final String? image,
    final int minStock,
    final bool trackStock,
    final bool isActive,
    final DateTime? createdAt,
    final DateTime? updatedAt,
    final String syncStatus,
    final DateTime? lastSyncedAt,
  }) = _$ProductImpl;

  factory _Product.fromJson(Map<String, dynamic> json) = _$ProductImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get barcode;
  @override
  String? get sku;
  @override
  String? get categoryId;
  @override
  String? get unitId;
  @override
  double get costPrice;
  @override
  double get salePrice;
  @override
  double? get wholesalePrice;
  @override
  double? get minPrice;
  @override
  double get taxRate;
  @override
  bool get isTaxIncluded;
  @override
  String? get description;
  @override
  String? get image;
  @override
  int get minStock;
  @override
  bool get trackStock;
  @override
  bool get isActive;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt; // Sync fields
  @override
  String get syncStatus;
  @override
  DateTime? get lastSyncedAt;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductWithDetails _$ProductWithDetailsFromJson(Map<String, dynamic> json) {
  return _ProductWithDetails.fromJson(json);
}

/// @nodoc
mixin _$ProductWithDetails {
  Product get product => throw _privateConstructorUsedError;
  Category? get category => throw _privateConstructorUsedError;
  Unit? get unit => throw _privateConstructorUsedError;
  double get currentStock => throw _privateConstructorUsedError;
  List<ProductUnit> get productUnits => throw _privateConstructorUsedError;

  /// Serializes this ProductWithDetails to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductWithDetailsCopyWith<ProductWithDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductWithDetailsCopyWith<$Res> {
  factory $ProductWithDetailsCopyWith(
    ProductWithDetails value,
    $Res Function(ProductWithDetails) then,
  ) = _$ProductWithDetailsCopyWithImpl<$Res, ProductWithDetails>;
  @useResult
  $Res call({
    Product product,
    Category? category,
    Unit? unit,
    double currentStock,
    List<ProductUnit> productUnits,
  });

  $ProductCopyWith<$Res> get product;
  $CategoryCopyWith<$Res>? get category;
  $UnitCopyWith<$Res>? get unit;
}

/// @nodoc
class _$ProductWithDetailsCopyWithImpl<$Res, $Val extends ProductWithDetails>
    implements $ProductWithDetailsCopyWith<$Res> {
  _$ProductWithDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? category = freezed,
    Object? unit = freezed,
    Object? currentStock = null,
    Object? productUnits = null,
  }) {
    return _then(
      _value.copyWith(
            product: null == product
                ? _value.product
                : product // ignore: cast_nullable_to_non_nullable
                      as Product,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as Category?,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as Unit?,
            currentStock: null == currentStock
                ? _value.currentStock
                : currentStock // ignore: cast_nullable_to_non_nullable
                      as double,
            productUnits: null == productUnits
                ? _value.productUnits
                : productUnits // ignore: cast_nullable_to_non_nullable
                      as List<ProductUnit>,
          )
          as $Val,
    );
  }

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductCopyWith<$Res> get product {
    return $ProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $CategoryCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UnitCopyWith<$Res>? get unit {
    if (_value.unit == null) {
      return null;
    }

    return $UnitCopyWith<$Res>(_value.unit!, (value) {
      return _then(_value.copyWith(unit: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductWithDetailsImplCopyWith<$Res>
    implements $ProductWithDetailsCopyWith<$Res> {
  factory _$$ProductWithDetailsImplCopyWith(
    _$ProductWithDetailsImpl value,
    $Res Function(_$ProductWithDetailsImpl) then,
  ) = __$$ProductWithDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Product product,
    Category? category,
    Unit? unit,
    double currentStock,
    List<ProductUnit> productUnits,
  });

  @override
  $ProductCopyWith<$Res> get product;
  @override
  $CategoryCopyWith<$Res>? get category;
  @override
  $UnitCopyWith<$Res>? get unit;
}

/// @nodoc
class __$$ProductWithDetailsImplCopyWithImpl<$Res>
    extends _$ProductWithDetailsCopyWithImpl<$Res, _$ProductWithDetailsImpl>
    implements _$$ProductWithDetailsImplCopyWith<$Res> {
  __$$ProductWithDetailsImplCopyWithImpl(
    _$ProductWithDetailsImpl _value,
    $Res Function(_$ProductWithDetailsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? category = freezed,
    Object? unit = freezed,
    Object? currentStock = null,
    Object? productUnits = null,
  }) {
    return _then(
      _$ProductWithDetailsImpl(
        product: null == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as Product,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as Category?,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as Unit?,
        currentStock: null == currentStock
            ? _value.currentStock
            : currentStock // ignore: cast_nullable_to_non_nullable
                  as double,
        productUnits: null == productUnits
            ? _value._productUnits
            : productUnits // ignore: cast_nullable_to_non_nullable
                  as List<ProductUnit>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductWithDetailsImpl implements _ProductWithDetails {
  const _$ProductWithDetailsImpl({
    required this.product,
    this.category,
    this.unit,
    this.currentStock = 0.0,
    final List<ProductUnit> productUnits = const [],
  }) : _productUnits = productUnits;

  factory _$ProductWithDetailsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductWithDetailsImplFromJson(json);

  @override
  final Product product;
  @override
  final Category? category;
  @override
  final Unit? unit;
  @override
  @JsonKey()
  final double currentStock;
  final List<ProductUnit> _productUnits;
  @override
  @JsonKey()
  List<ProductUnit> get productUnits {
    if (_productUnits is EqualUnmodifiableListView) return _productUnits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productUnits);
  }

  @override
  String toString() {
    return 'ProductWithDetails(product: $product, category: $category, unit: $unit, currentStock: $currentStock, productUnits: $productUnits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductWithDetailsImpl &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.currentStock, currentStock) ||
                other.currentStock == currentStock) &&
            const DeepCollectionEquality().equals(
              other._productUnits,
              _productUnits,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    product,
    category,
    unit,
    currentStock,
    const DeepCollectionEquality().hash(_productUnits),
  );

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductWithDetailsImplCopyWith<_$ProductWithDetailsImpl> get copyWith =>
      __$$ProductWithDetailsImplCopyWithImpl<_$ProductWithDetailsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductWithDetailsImplToJson(this);
  }
}

abstract class _ProductWithDetails implements ProductWithDetails {
  const factory _ProductWithDetails({
    required final Product product,
    final Category? category,
    final Unit? unit,
    final double currentStock,
    final List<ProductUnit> productUnits,
  }) = _$ProductWithDetailsImpl;

  factory _ProductWithDetails.fromJson(Map<String, dynamic> json) =
      _$ProductWithDetailsImpl.fromJson;

  @override
  Product get product;
  @override
  Category? get category;
  @override
  Unit? get unit;
  @override
  double get currentStock;
  @override
  List<ProductUnit> get productUnits;

  /// Create a copy of ProductWithDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductWithDetailsImplCopyWith<_$ProductWithDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  int get displayOrder => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String get syncStatus => throw _privateConstructorUsedError;

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCopyWith<Category> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCopyWith<$Res> {
  factory $CategoryCopyWith(Category value, $Res Function(Category) then) =
      _$CategoryCopyWithImpl<$Res, Category>;
  @useResult
  $Res call({
    String id,
    String name,
    String? nameAr,
    String? description,
    String? image,
    int displayOrder,
    bool isActive,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class _$CategoryCopyWithImpl<$Res, $Val extends Category>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nameAr = freezed,
    Object? description = freezed,
    Object? image = freezed,
    Object? displayOrder = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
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
            nameAr: freezed == nameAr
                ? _value.nameAr
                : nameAr // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String?,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryImplCopyWith<$Res>
    implements $CategoryCopyWith<$Res> {
  factory _$$CategoryImplCopyWith(
    _$CategoryImpl value,
    $Res Function(_$CategoryImpl) then,
  ) = __$$CategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? nameAr,
    String? description,
    String? image,
    int displayOrder,
    bool isActive,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class __$$CategoryImplCopyWithImpl<$Res>
    extends _$CategoryCopyWithImpl<$Res, _$CategoryImpl>
    implements _$$CategoryImplCopyWith<$Res> {
  __$$CategoryImplCopyWithImpl(
    _$CategoryImpl _value,
    $Res Function(_$CategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? nameAr = freezed,
    Object? description = freezed,
    Object? image = freezed,
    Object? displayOrder = null,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
  }) {
    return _then(
      _$CategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        nameAr: freezed == nameAr
            ? _value.nameAr
            : nameAr // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({
    required this.id,
    required this.name,
    this.nameAr,
    this.description,
    this.image,
    this.displayOrder = 0,
    this.isActive = true,
    this.createdAt,
    this.syncStatus = 'pending',
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? nameAr;
  @override
  final String? description;
  @override
  final String? image;
  @override
  @JsonKey()
  final int displayOrder;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? createdAt;
  @override
  @JsonKey()
  final String syncStatus;

  @override
  String toString() {
    return 'Category(id: $id, name: $name, nameAr: $nameAr, description: $description, image: $image, displayOrder: $displayOrder, isActive: $isActive, createdAt: $createdAt, syncStatus: $syncStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    nameAr,
    description,
    image,
    displayOrder,
    isActive,
    createdAt,
    syncStatus,
  );

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      __$$CategoryImplCopyWithImpl<_$CategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryImplToJson(this);
  }
}

abstract class _Category implements Category {
  const factory _Category({
    required final String id,
    required final String name,
    final String? nameAr,
    final String? description,
    final String? image,
    final int displayOrder,
    final bool isActive,
    final DateTime? createdAt,
    final String syncStatus,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get nameAr;
  @override
  String? get description;
  @override
  String? get image;
  @override
  int get displayOrder;
  @override
  bool get isActive;
  @override
  DateTime? get createdAt;
  @override
  String get syncStatus;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Unit _$UnitFromJson(Map<String, dynamic> json) {
  return _Unit.fromJson(json);
}

/// @nodoc
mixin _$Unit {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get symbol => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String get syncStatus => throw _privateConstructorUsedError;

  /// Serializes this Unit to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Unit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UnitCopyWith<Unit> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnitCopyWith<$Res> {
  factory $UnitCopyWith(Unit value, $Res Function(Unit) then) =
      _$UnitCopyWithImpl<$Res, Unit>;
  @useResult
  $Res call({
    String id,
    String name,
    String? symbol,
    bool isDefault,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class _$UnitCopyWithImpl<$Res, $Val extends Unit>
    implements $UnitCopyWith<$Res> {
  _$UnitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Unit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? symbol = freezed,
    Object? isDefault = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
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
            symbol: freezed == symbol
                ? _value.symbol
                : symbol // ignore: cast_nullable_to_non_nullable
                      as String?,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UnitImplCopyWith<$Res> implements $UnitCopyWith<$Res> {
  factory _$$UnitImplCopyWith(
    _$UnitImpl value,
    $Res Function(_$UnitImpl) then,
  ) = __$$UnitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? symbol,
    bool isDefault,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class __$$UnitImplCopyWithImpl<$Res>
    extends _$UnitCopyWithImpl<$Res, _$UnitImpl>
    implements _$$UnitImplCopyWith<$Res> {
  __$$UnitImplCopyWithImpl(_$UnitImpl _value, $Res Function(_$UnitImpl) _then)
    : super(_value, _then);

  /// Create a copy of Unit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? symbol = freezed,
    Object? isDefault = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
  }) {
    return _then(
      _$UnitImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        symbol: freezed == symbol
            ? _value.symbol
            : symbol // ignore: cast_nullable_to_non_nullable
                  as String?,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UnitImpl implements _Unit {
  const _$UnitImpl({
    required this.id,
    required this.name,
    this.symbol,
    this.isDefault = false,
    this.createdAt,
    this.syncStatus = 'pending',
  });

  factory _$UnitImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnitImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? symbol;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  final DateTime? createdAt;
  @override
  @JsonKey()
  final String syncStatus;

  @override
  String toString() {
    return 'Unit(id: $id, name: $name, symbol: $symbol, isDefault: $isDefault, createdAt: $createdAt, syncStatus: $syncStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnitImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    symbol,
    isDefault,
    createdAt,
    syncStatus,
  );

  /// Create a copy of Unit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnitImplCopyWith<_$UnitImpl> get copyWith =>
      __$$UnitImplCopyWithImpl<_$UnitImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UnitImplToJson(this);
  }
}

abstract class _Unit implements Unit {
  const factory _Unit({
    required final String id,
    required final String name,
    final String? symbol,
    final bool isDefault,
    final DateTime? createdAt,
    final String syncStatus,
  }) = _$UnitImpl;

  factory _Unit.fromJson(Map<String, dynamic> json) = _$UnitImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get symbol;
  @override
  bool get isDefault;
  @override
  DateTime? get createdAt;
  @override
  String get syncStatus;

  /// Create a copy of Unit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnitImplCopyWith<_$UnitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductUnit _$ProductUnitFromJson(Map<String, dynamic> json) {
  return _ProductUnit.fromJson(json);
}

/// @nodoc
mixin _$ProductUnit {
  String get id => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  String get unitId => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;
  double get conversionFactor => throw _privateConstructorUsedError;
  double get salePrice => throw _privateConstructorUsedError;
  double? get costPrice => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String get syncStatus => throw _privateConstructorUsedError;

  /// Serializes this ProductUnit to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductUnit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductUnitCopyWith<ProductUnit> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductUnitCopyWith<$Res> {
  factory $ProductUnitCopyWith(
    ProductUnit value,
    $Res Function(ProductUnit) then,
  ) = _$ProductUnitCopyWithImpl<$Res, ProductUnit>;
  @useResult
  $Res call({
    String id,
    String productId,
    String unitId,
    String? barcode,
    double conversionFactor,
    double salePrice,
    double? costPrice,
    bool isDefault,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class _$ProductUnitCopyWithImpl<$Res, $Val extends ProductUnit>
    implements $ProductUnitCopyWith<$Res> {
  _$ProductUnitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductUnit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? unitId = null,
    Object? barcode = freezed,
    Object? conversionFactor = null,
    Object? salePrice = null,
    Object? costPrice = freezed,
    Object? isDefault = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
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
            unitId: null == unitId
                ? _value.unitId
                : unitId // ignore: cast_nullable_to_non_nullable
                      as String,
            barcode: freezed == barcode
                ? _value.barcode
                : barcode // ignore: cast_nullable_to_non_nullable
                      as String?,
            conversionFactor: null == conversionFactor
                ? _value.conversionFactor
                : conversionFactor // ignore: cast_nullable_to_non_nullable
                      as double,
            salePrice: null == salePrice
                ? _value.salePrice
                : salePrice // ignore: cast_nullable_to_non_nullable
                      as double,
            costPrice: freezed == costPrice
                ? _value.costPrice
                : costPrice // ignore: cast_nullable_to_non_nullable
                      as double?,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductUnitImplCopyWith<$Res>
    implements $ProductUnitCopyWith<$Res> {
  factory _$$ProductUnitImplCopyWith(
    _$ProductUnitImpl value,
    $Res Function(_$ProductUnitImpl) then,
  ) = __$$ProductUnitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String productId,
    String unitId,
    String? barcode,
    double conversionFactor,
    double salePrice,
    double? costPrice,
    bool isDefault,
    DateTime? createdAt,
    String syncStatus,
  });
}

/// @nodoc
class __$$ProductUnitImplCopyWithImpl<$Res>
    extends _$ProductUnitCopyWithImpl<$Res, _$ProductUnitImpl>
    implements _$$ProductUnitImplCopyWith<$Res> {
  __$$ProductUnitImplCopyWithImpl(
    _$ProductUnitImpl _value,
    $Res Function(_$ProductUnitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductUnit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? unitId = null,
    Object? barcode = freezed,
    Object? conversionFactor = null,
    Object? salePrice = null,
    Object? costPrice = freezed,
    Object? isDefault = null,
    Object? createdAt = freezed,
    Object? syncStatus = null,
  }) {
    return _then(
      _$ProductUnitImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        productId: null == productId
            ? _value.productId
            : productId // ignore: cast_nullable_to_non_nullable
                  as String,
        unitId: null == unitId
            ? _value.unitId
            : unitId // ignore: cast_nullable_to_non_nullable
                  as String,
        barcode: freezed == barcode
            ? _value.barcode
            : barcode // ignore: cast_nullable_to_non_nullable
                  as String?,
        conversionFactor: null == conversionFactor
            ? _value.conversionFactor
            : conversionFactor // ignore: cast_nullable_to_non_nullable
                  as double,
        salePrice: null == salePrice
            ? _value.salePrice
            : salePrice // ignore: cast_nullable_to_non_nullable
                  as double,
        costPrice: freezed == costPrice
            ? _value.costPrice
            : costPrice // ignore: cast_nullable_to_non_nullable
                  as double?,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductUnitImpl implements _ProductUnit {
  const _$ProductUnitImpl({
    required this.id,
    required this.productId,
    required this.unitId,
    this.barcode,
    this.conversionFactor = 1.0,
    this.salePrice = 0.0,
    this.costPrice,
    this.isDefault = false,
    this.createdAt,
    this.syncStatus = 'pending',
  });

  factory _$ProductUnitImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductUnitImplFromJson(json);

  @override
  final String id;
  @override
  final String productId;
  @override
  final String unitId;
  @override
  final String? barcode;
  @override
  @JsonKey()
  final double conversionFactor;
  @override
  @JsonKey()
  final double salePrice;
  @override
  final double? costPrice;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  final DateTime? createdAt;
  @override
  @JsonKey()
  final String syncStatus;

  @override
  String toString() {
    return 'ProductUnit(id: $id, productId: $productId, unitId: $unitId, barcode: $barcode, conversionFactor: $conversionFactor, salePrice: $salePrice, costPrice: $costPrice, isDefault: $isDefault, createdAt: $createdAt, syncStatus: $syncStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductUnitImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.unitId, unitId) || other.unitId == unitId) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.salePrice, salePrice) ||
                other.salePrice == salePrice) &&
            (identical(other.costPrice, costPrice) ||
                other.costPrice == costPrice) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    productId,
    unitId,
    barcode,
    conversionFactor,
    salePrice,
    costPrice,
    isDefault,
    createdAt,
    syncStatus,
  );

  /// Create a copy of ProductUnit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductUnitImplCopyWith<_$ProductUnitImpl> get copyWith =>
      __$$ProductUnitImplCopyWithImpl<_$ProductUnitImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductUnitImplToJson(this);
  }
}

abstract class _ProductUnit implements ProductUnit {
  const factory _ProductUnit({
    required final String id,
    required final String productId,
    required final String unitId,
    final String? barcode,
    final double conversionFactor,
    final double salePrice,
    final double? costPrice,
    final bool isDefault,
    final DateTime? createdAt,
    final String syncStatus,
  }) = _$ProductUnitImpl;

  factory _ProductUnit.fromJson(Map<String, dynamic> json) =
      _$ProductUnitImpl.fromJson;

  @override
  String get id;
  @override
  String get productId;
  @override
  String get unitId;
  @override
  String? get barcode;
  @override
  double get conversionFactor;
  @override
  double get salePrice;
  @override
  double? get costPrice;
  @override
  bool get isDefault;
  @override
  DateTime? get createdAt;
  @override
  String get syncStatus;

  /// Create a copy of ProductUnit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductUnitImplCopyWith<_$ProductUnitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductStock _$ProductStockFromJson(Map<String, dynamic> json) {
  return _ProductStock.fromJson(json);
}

/// @nodoc
mixin _$ProductStock {
  String get id => throw _privateConstructorUsedError;
  String get productId => throw _privateConstructorUsedError;
  String get warehouseId => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  double get reservedQuantity => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String get syncStatus => throw _privateConstructorUsedError;

  /// Serializes this ProductStock to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductStock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductStockCopyWith<ProductStock> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductStockCopyWith<$Res> {
  factory $ProductStockCopyWith(
    ProductStock value,
    $Res Function(ProductStock) then,
  ) = _$ProductStockCopyWithImpl<$Res, ProductStock>;
  @useResult
  $Res call({
    String id,
    String productId,
    String warehouseId,
    double quantity,
    double reservedQuantity,
    DateTime? updatedAt,
    String syncStatus,
  });
}

/// @nodoc
class _$ProductStockCopyWithImpl<$Res, $Val extends ProductStock>
    implements $ProductStockCopyWith<$Res> {
  _$ProductStockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductStock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? warehouseId = null,
    Object? quantity = null,
    Object? reservedQuantity = null,
    Object? updatedAt = freezed,
    Object? syncStatus = null,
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
            warehouseId: null == warehouseId
                ? _value.warehouseId
                : warehouseId // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as double,
            reservedQuantity: null == reservedQuantity
                ? _value.reservedQuantity
                : reservedQuantity // ignore: cast_nullable_to_non_nullable
                      as double,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            syncStatus: null == syncStatus
                ? _value.syncStatus
                : syncStatus // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductStockImplCopyWith<$Res>
    implements $ProductStockCopyWith<$Res> {
  factory _$$ProductStockImplCopyWith(
    _$ProductStockImpl value,
    $Res Function(_$ProductStockImpl) then,
  ) = __$$ProductStockImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String productId,
    String warehouseId,
    double quantity,
    double reservedQuantity,
    DateTime? updatedAt,
    String syncStatus,
  });
}

/// @nodoc
class __$$ProductStockImplCopyWithImpl<$Res>
    extends _$ProductStockCopyWithImpl<$Res, _$ProductStockImpl>
    implements _$$ProductStockImplCopyWith<$Res> {
  __$$ProductStockImplCopyWithImpl(
    _$ProductStockImpl _value,
    $Res Function(_$ProductStockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductStock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = null,
    Object? warehouseId = null,
    Object? quantity = null,
    Object? reservedQuantity = null,
    Object? updatedAt = freezed,
    Object? syncStatus = null,
  }) {
    return _then(
      _$ProductStockImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        productId: null == productId
            ? _value.productId
            : productId // ignore: cast_nullable_to_non_nullable
                  as String,
        warehouseId: null == warehouseId
            ? _value.warehouseId
            : warehouseId // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as double,
        reservedQuantity: null == reservedQuantity
            ? _value.reservedQuantity
            : reservedQuantity // ignore: cast_nullable_to_non_nullable
                  as double,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        syncStatus: null == syncStatus
            ? _value.syncStatus
            : syncStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductStockImpl implements _ProductStock {
  const _$ProductStockImpl({
    required this.id,
    required this.productId,
    required this.warehouseId,
    this.quantity = 0.0,
    this.reservedQuantity = 0.0,
    this.updatedAt,
    this.syncStatus = 'pending',
  });

  factory _$ProductStockImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductStockImplFromJson(json);

  @override
  final String id;
  @override
  final String productId;
  @override
  final String warehouseId;
  @override
  @JsonKey()
  final double quantity;
  @override
  @JsonKey()
  final double reservedQuantity;
  @override
  final DateTime? updatedAt;
  @override
  @JsonKey()
  final String syncStatus;

  @override
  String toString() {
    return 'ProductStock(id: $id, productId: $productId, warehouseId: $warehouseId, quantity: $quantity, reservedQuantity: $reservedQuantity, updatedAt: $updatedAt, syncStatus: $syncStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductStockImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.reservedQuantity, reservedQuantity) ||
                other.reservedQuantity == reservedQuantity) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.syncStatus, syncStatus) ||
                other.syncStatus == syncStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    productId,
    warehouseId,
    quantity,
    reservedQuantity,
    updatedAt,
    syncStatus,
  );

  /// Create a copy of ProductStock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductStockImplCopyWith<_$ProductStockImpl> get copyWith =>
      __$$ProductStockImplCopyWithImpl<_$ProductStockImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductStockImplToJson(this);
  }
}

abstract class _ProductStock implements ProductStock {
  const factory _ProductStock({
    required final String id,
    required final String productId,
    required final String warehouseId,
    final double quantity,
    final double reservedQuantity,
    final DateTime? updatedAt,
    final String syncStatus,
  }) = _$ProductStockImpl;

  factory _ProductStock.fromJson(Map<String, dynamic> json) =
      _$ProductStockImpl.fromJson;

  @override
  String get id;
  @override
  String get productId;
  @override
  String get warehouseId;
  @override
  double get quantity;
  @override
  double get reservedQuantity;
  @override
  DateTime? get updatedAt;
  @override
  String get syncStatus;

  /// Create a copy of ProductStock
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductStockImplCopyWith<_$ProductStockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
