// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PendingOrder _$PendingOrderFromJson(Map<String, dynamic> json) {
  return _PendingOrder.fromJson(json);
}

/// @nodoc
mixin _$PendingOrder {
  /// Unique ID for this pending order
  String get id => throw _privateConstructorUsedError;

  /// Cart items at time of suspension
  List<CartItem> get items => throw _privateConstructorUsedError;

  /// When the order was suspended
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Customer name (if selected)
  String? get customerName => throw _privateConstructorUsedError;

  /// Customer ID (if selected)
  String? get customerId => throw _privateConstructorUsedError;

  /// Notes added by cashier
  String? get notes => throw _privateConstructorUsedError;

  /// Selected price type ID
  String? get priceTypeId => throw _privateConstructorUsedError;

  /// Discount percent applied
  double get discountPercent => throw _privateConstructorUsedError;

  /// Discount amount applied
  double get discountAmount => throw _privateConstructorUsedError;

  /// Serializes this PendingOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PendingOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PendingOrderCopyWith<PendingOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PendingOrderCopyWith<$Res> {
  factory $PendingOrderCopyWith(
    PendingOrder value,
    $Res Function(PendingOrder) then,
  ) = _$PendingOrderCopyWithImpl<$Res, PendingOrder>;
  @useResult
  $Res call({
    String id,
    List<CartItem> items,
    DateTime createdAt,
    String? customerName,
    String? customerId,
    String? notes,
    String? priceTypeId,
    double discountPercent,
    double discountAmount,
  });
}

/// @nodoc
class _$PendingOrderCopyWithImpl<$Res, $Val extends PendingOrder>
    implements $PendingOrderCopyWith<$Res> {
  _$PendingOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PendingOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? items = null,
    Object? createdAt = null,
    Object? customerName = freezed,
    Object? customerId = freezed,
    Object? notes = freezed,
    Object? priceTypeId = freezed,
    Object? discountPercent = null,
    Object? discountAmount = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<CartItem>,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            customerName: freezed == customerName
                ? _value.customerName
                : customerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            customerId: freezed == customerId
                ? _value.customerId
                : customerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            priceTypeId: freezed == priceTypeId
                ? _value.priceTypeId
                : priceTypeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            discountPercent: null == discountPercent
                ? _value.discountPercent
                : discountPercent // ignore: cast_nullable_to_non_nullable
                      as double,
            discountAmount: null == discountAmount
                ? _value.discountAmount
                : discountAmount // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PendingOrderImplCopyWith<$Res>
    implements $PendingOrderCopyWith<$Res> {
  factory _$$PendingOrderImplCopyWith(
    _$PendingOrderImpl value,
    $Res Function(_$PendingOrderImpl) then,
  ) = __$$PendingOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    List<CartItem> items,
    DateTime createdAt,
    String? customerName,
    String? customerId,
    String? notes,
    String? priceTypeId,
    double discountPercent,
    double discountAmount,
  });
}

/// @nodoc
class __$$PendingOrderImplCopyWithImpl<$Res>
    extends _$PendingOrderCopyWithImpl<$Res, _$PendingOrderImpl>
    implements _$$PendingOrderImplCopyWith<$Res> {
  __$$PendingOrderImplCopyWithImpl(
    _$PendingOrderImpl _value,
    $Res Function(_$PendingOrderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PendingOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? items = null,
    Object? createdAt = null,
    Object? customerName = freezed,
    Object? customerId = freezed,
    Object? notes = freezed,
    Object? priceTypeId = freezed,
    Object? discountPercent = null,
    Object? discountAmount = null,
  }) {
    return _then(
      _$PendingOrderImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<CartItem>,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        customerName: freezed == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        customerId: freezed == customerId
            ? _value.customerId
            : customerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        priceTypeId: freezed == priceTypeId
            ? _value.priceTypeId
            : priceTypeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        discountPercent: null == discountPercent
            ? _value.discountPercent
            : discountPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        discountAmount: null == discountAmount
            ? _value.discountAmount
            : discountAmount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PendingOrderImpl implements _PendingOrder {
  const _$PendingOrderImpl({
    required this.id,
    required final List<CartItem> items,
    required this.createdAt,
    this.customerName,
    this.customerId,
    this.notes,
    this.priceTypeId,
    this.discountPercent = 0,
    this.discountAmount = 0,
  }) : _items = items;

  factory _$PendingOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$PendingOrderImplFromJson(json);

  /// Unique ID for this pending order
  @override
  final String id;

  /// Cart items at time of suspension
  final List<CartItem> _items;

  /// Cart items at time of suspension
  @override
  List<CartItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// When the order was suspended
  @override
  final DateTime createdAt;

  /// Customer name (if selected)
  @override
  final String? customerName;

  /// Customer ID (if selected)
  @override
  final String? customerId;

  /// Notes added by cashier
  @override
  final String? notes;

  /// Selected price type ID
  @override
  final String? priceTypeId;

  /// Discount percent applied
  @override
  @JsonKey()
  final double discountPercent;

  /// Discount amount applied
  @override
  @JsonKey()
  final double discountAmount;

  @override
  String toString() {
    return 'PendingOrder(id: $id, items: $items, createdAt: $createdAt, customerName: $customerName, customerId: $customerId, notes: $notes, priceTypeId: $priceTypeId, discountPercent: $discountPercent, discountAmount: $discountAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PendingOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.priceTypeId, priceTypeId) ||
                other.priceTypeId == priceTypeId) &&
            (identical(other.discountPercent, discountPercent) ||
                other.discountPercent == discountPercent) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    const DeepCollectionEquality().hash(_items),
    createdAt,
    customerName,
    customerId,
    notes,
    priceTypeId,
    discountPercent,
    discountAmount,
  );

  /// Create a copy of PendingOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PendingOrderImplCopyWith<_$PendingOrderImpl> get copyWith =>
      __$$PendingOrderImplCopyWithImpl<_$PendingOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PendingOrderImplToJson(this);
  }
}

abstract class _PendingOrder implements PendingOrder {
  const factory _PendingOrder({
    required final String id,
    required final List<CartItem> items,
    required final DateTime createdAt,
    final String? customerName,
    final String? customerId,
    final String? notes,
    final String? priceTypeId,
    final double discountPercent,
    final double discountAmount,
  }) = _$PendingOrderImpl;

  factory _PendingOrder.fromJson(Map<String, dynamic> json) =
      _$PendingOrderImpl.fromJson;

  /// Unique ID for this pending order
  @override
  String get id;

  /// Cart items at time of suspension
  @override
  List<CartItem> get items;

  /// When the order was suspended
  @override
  DateTime get createdAt;

  /// Customer name (if selected)
  @override
  String? get customerName;

  /// Customer ID (if selected)
  @override
  String? get customerId;

  /// Notes added by cashier
  @override
  String? get notes;

  /// Selected price type ID
  @override
  String? get priceTypeId;

  /// Discount percent applied
  @override
  double get discountPercent;

  /// Discount amount applied
  @override
  double get discountAmount;

  /// Create a copy of PendingOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PendingOrderImplCopyWith<_$PendingOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
