// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'license_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LicenseData _$LicenseDataFromJson(Map<String, dynamic> json) {
  return _LicenseData.fromJson(json);
}

/// @nodoc
mixin _$LicenseData {
  String get licenseKey => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  DateTime get activationDate => throw _privateConstructorUsedError;
  DateTime? get expiryDate => throw _privateConstructorUsedError;
  String? get customerName => throw _privateConstructorUsedError;
  List<String>? get features => throw _privateConstructorUsedError;
  int? get maxDevices => throw _privateConstructorUsedError;
  DateTime? get lastOnlineCheck => throw _privateConstructorUsedError;
  bool get serverValidated =>
      throw _privateConstructorUsedError; // Sync credentials from server
  String? get clientId => throw _privateConstructorUsedError;
  String? get branchId => throw _privateConstructorUsedError;
  String? get syncToken => throw _privateConstructorUsedError;
  String? get merchantName =>
      throw _privateConstructorUsedError; // Sync settings from server
  int get syncInterval => throw _privateConstructorUsedError;
  bool get enableSync => throw _privateConstructorUsedError;
  bool get enableOfflineMode => throw _privateConstructorUsedError;
  bool get autoUpdate => throw _privateConstructorUsedError;

  /// Serializes this LicenseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LicenseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LicenseDataCopyWith<LicenseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LicenseDataCopyWith<$Res> {
  factory $LicenseDataCopyWith(
    LicenseData value,
    $Res Function(LicenseData) then,
  ) = _$LicenseDataCopyWithImpl<$Res, LicenseData>;
  @useResult
  $Res call({
    String licenseKey,
    String deviceId,
    DateTime activationDate,
    DateTime? expiryDate,
    String? customerName,
    List<String>? features,
    int? maxDevices,
    DateTime? lastOnlineCheck,
    bool serverValidated,
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    int syncInterval,
    bool enableSync,
    bool enableOfflineMode,
    bool autoUpdate,
  });
}

/// @nodoc
class _$LicenseDataCopyWithImpl<$Res, $Val extends LicenseData>
    implements $LicenseDataCopyWith<$Res> {
  _$LicenseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LicenseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? licenseKey = null,
    Object? deviceId = null,
    Object? activationDate = null,
    Object? expiryDate = freezed,
    Object? customerName = freezed,
    Object? features = freezed,
    Object? maxDevices = freezed,
    Object? lastOnlineCheck = freezed,
    Object? serverValidated = null,
    Object? clientId = freezed,
    Object? branchId = freezed,
    Object? syncToken = freezed,
    Object? merchantName = freezed,
    Object? syncInterval = null,
    Object? enableSync = null,
    Object? enableOfflineMode = null,
    Object? autoUpdate = null,
  }) {
    return _then(
      _value.copyWith(
            licenseKey: null == licenseKey
                ? _value.licenseKey
                : licenseKey // ignore: cast_nullable_to_non_nullable
                      as String,
            deviceId: null == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String,
            activationDate: null == activationDate
                ? _value.activationDate
                : activationDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            customerName: freezed == customerName
                ? _value.customerName
                : customerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            features: freezed == features
                ? _value.features
                : features // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            maxDevices: freezed == maxDevices
                ? _value.maxDevices
                : maxDevices // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastOnlineCheck: freezed == lastOnlineCheck
                ? _value.lastOnlineCheck
                : lastOnlineCheck // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            serverValidated: null == serverValidated
                ? _value.serverValidated
                : serverValidated // ignore: cast_nullable_to_non_nullable
                      as bool,
            clientId: freezed == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String?,
            branchId: freezed == branchId
                ? _value.branchId
                : branchId // ignore: cast_nullable_to_non_nullable
                      as String?,
            syncToken: freezed == syncToken
                ? _value.syncToken
                : syncToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchantName: freezed == merchantName
                ? _value.merchantName
                : merchantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            syncInterval: null == syncInterval
                ? _value.syncInterval
                : syncInterval // ignore: cast_nullable_to_non_nullable
                      as int,
            enableSync: null == enableSync
                ? _value.enableSync
                : enableSync // ignore: cast_nullable_to_non_nullable
                      as bool,
            enableOfflineMode: null == enableOfflineMode
                ? _value.enableOfflineMode
                : enableOfflineMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoUpdate: null == autoUpdate
                ? _value.autoUpdate
                : autoUpdate // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LicenseDataImplCopyWith<$Res>
    implements $LicenseDataCopyWith<$Res> {
  factory _$$LicenseDataImplCopyWith(
    _$LicenseDataImpl value,
    $Res Function(_$LicenseDataImpl) then,
  ) = __$$LicenseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String licenseKey,
    String deviceId,
    DateTime activationDate,
    DateTime? expiryDate,
    String? customerName,
    List<String>? features,
    int? maxDevices,
    DateTime? lastOnlineCheck,
    bool serverValidated,
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    int syncInterval,
    bool enableSync,
    bool enableOfflineMode,
    bool autoUpdate,
  });
}

/// @nodoc
class __$$LicenseDataImplCopyWithImpl<$Res>
    extends _$LicenseDataCopyWithImpl<$Res, _$LicenseDataImpl>
    implements _$$LicenseDataImplCopyWith<$Res> {
  __$$LicenseDataImplCopyWithImpl(
    _$LicenseDataImpl _value,
    $Res Function(_$LicenseDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LicenseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? licenseKey = null,
    Object? deviceId = null,
    Object? activationDate = null,
    Object? expiryDate = freezed,
    Object? customerName = freezed,
    Object? features = freezed,
    Object? maxDevices = freezed,
    Object? lastOnlineCheck = freezed,
    Object? serverValidated = null,
    Object? clientId = freezed,
    Object? branchId = freezed,
    Object? syncToken = freezed,
    Object? merchantName = freezed,
    Object? syncInterval = null,
    Object? enableSync = null,
    Object? enableOfflineMode = null,
    Object? autoUpdate = null,
  }) {
    return _then(
      _$LicenseDataImpl(
        licenseKey: null == licenseKey
            ? _value.licenseKey
            : licenseKey // ignore: cast_nullable_to_non_nullable
                  as String,
        deviceId: null == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String,
        activationDate: null == activationDate
            ? _value.activationDate
            : activationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        customerName: freezed == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        features: freezed == features
            ? _value._features
            : features // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        maxDevices: freezed == maxDevices
            ? _value.maxDevices
            : maxDevices // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastOnlineCheck: freezed == lastOnlineCheck
            ? _value.lastOnlineCheck
            : lastOnlineCheck // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        serverValidated: null == serverValidated
            ? _value.serverValidated
            : serverValidated // ignore: cast_nullable_to_non_nullable
                  as bool,
        clientId: freezed == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        branchId: freezed == branchId
            ? _value.branchId
            : branchId // ignore: cast_nullable_to_non_nullable
                  as String?,
        syncToken: freezed == syncToken
            ? _value.syncToken
            : syncToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchantName: freezed == merchantName
            ? _value.merchantName
            : merchantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        syncInterval: null == syncInterval
            ? _value.syncInterval
            : syncInterval // ignore: cast_nullable_to_non_nullable
                  as int,
        enableSync: null == enableSync
            ? _value.enableSync
            : enableSync // ignore: cast_nullable_to_non_nullable
                  as bool,
        enableOfflineMode: null == enableOfflineMode
            ? _value.enableOfflineMode
            : enableOfflineMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoUpdate: null == autoUpdate
            ? _value.autoUpdate
            : autoUpdate // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LicenseDataImpl implements _LicenseData {
  const _$LicenseDataImpl({
    required this.licenseKey,
    required this.deviceId,
    required this.activationDate,
    this.expiryDate,
    this.customerName,
    final List<String>? features,
    this.maxDevices,
    this.lastOnlineCheck,
    this.serverValidated = false,
    this.clientId,
    this.branchId,
    this.syncToken,
    this.merchantName,
    this.syncInterval = 300000,
    this.enableSync = true,
    this.enableOfflineMode = false,
    this.autoUpdate = true,
  }) : _features = features;

  factory _$LicenseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LicenseDataImplFromJson(json);

  @override
  final String licenseKey;
  @override
  final String deviceId;
  @override
  final DateTime activationDate;
  @override
  final DateTime? expiryDate;
  @override
  final String? customerName;
  final List<String>? _features;
  @override
  List<String>? get features {
    final value = _features;
    if (value == null) return null;
    if (_features is EqualUnmodifiableListView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? maxDevices;
  @override
  final DateTime? lastOnlineCheck;
  @override
  @JsonKey()
  final bool serverValidated;
  // Sync credentials from server
  @override
  final String? clientId;
  @override
  final String? branchId;
  @override
  final String? syncToken;
  @override
  final String? merchantName;
  // Sync settings from server
  @override
  @JsonKey()
  final int syncInterval;
  @override
  @JsonKey()
  final bool enableSync;
  @override
  @JsonKey()
  final bool enableOfflineMode;
  @override
  @JsonKey()
  final bool autoUpdate;

  @override
  String toString() {
    return 'LicenseData(licenseKey: $licenseKey, deviceId: $deviceId, activationDate: $activationDate, expiryDate: $expiryDate, customerName: $customerName, features: $features, maxDevices: $maxDevices, lastOnlineCheck: $lastOnlineCheck, serverValidated: $serverValidated, clientId: $clientId, branchId: $branchId, syncToken: $syncToken, merchantName: $merchantName, syncInterval: $syncInterval, enableSync: $enableSync, enableOfflineMode: $enableOfflineMode, autoUpdate: $autoUpdate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseDataImpl &&
            (identical(other.licenseKey, licenseKey) ||
                other.licenseKey == licenseKey) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.activationDate, activationDate) ||
                other.activationDate == activationDate) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            const DeepCollectionEquality().equals(other._features, _features) &&
            (identical(other.maxDevices, maxDevices) ||
                other.maxDevices == maxDevices) &&
            (identical(other.lastOnlineCheck, lastOnlineCheck) ||
                other.lastOnlineCheck == lastOnlineCheck) &&
            (identical(other.serverValidated, serverValidated) ||
                other.serverValidated == serverValidated) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.syncToken, syncToken) ||
                other.syncToken == syncToken) &&
            (identical(other.merchantName, merchantName) ||
                other.merchantName == merchantName) &&
            (identical(other.syncInterval, syncInterval) ||
                other.syncInterval == syncInterval) &&
            (identical(other.enableSync, enableSync) ||
                other.enableSync == enableSync) &&
            (identical(other.enableOfflineMode, enableOfflineMode) ||
                other.enableOfflineMode == enableOfflineMode) &&
            (identical(other.autoUpdate, autoUpdate) ||
                other.autoUpdate == autoUpdate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    licenseKey,
    deviceId,
    activationDate,
    expiryDate,
    customerName,
    const DeepCollectionEquality().hash(_features),
    maxDevices,
    lastOnlineCheck,
    serverValidated,
    clientId,
    branchId,
    syncToken,
    merchantName,
    syncInterval,
    enableSync,
    enableOfflineMode,
    autoUpdate,
  );

  /// Create a copy of LicenseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseDataImplCopyWith<_$LicenseDataImpl> get copyWith =>
      __$$LicenseDataImplCopyWithImpl<_$LicenseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LicenseDataImplToJson(this);
  }
}

abstract class _LicenseData implements LicenseData {
  const factory _LicenseData({
    required final String licenseKey,
    required final String deviceId,
    required final DateTime activationDate,
    final DateTime? expiryDate,
    final String? customerName,
    final List<String>? features,
    final int? maxDevices,
    final DateTime? lastOnlineCheck,
    final bool serverValidated,
    final String? clientId,
    final String? branchId,
    final String? syncToken,
    final String? merchantName,
    final int syncInterval,
    final bool enableSync,
    final bool enableOfflineMode,
    final bool autoUpdate,
  }) = _$LicenseDataImpl;

  factory _LicenseData.fromJson(Map<String, dynamic> json) =
      _$LicenseDataImpl.fromJson;

  @override
  String get licenseKey;
  @override
  String get deviceId;
  @override
  DateTime get activationDate;
  @override
  DateTime? get expiryDate;
  @override
  String? get customerName;
  @override
  List<String>? get features;
  @override
  int? get maxDevices;
  @override
  DateTime? get lastOnlineCheck;
  @override
  bool get serverValidated; // Sync credentials from server
  @override
  String? get clientId;
  @override
  String? get branchId;
  @override
  String? get syncToken;
  @override
  String? get merchantName; // Sync settings from server
  @override
  int get syncInterval;
  @override
  bool get enableSync;
  @override
  bool get enableOfflineMode;
  @override
  bool get autoUpdate;

  /// Create a copy of LicenseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LicenseDataImplCopyWith<_$LicenseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LicenseResult {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LicenseData data, String message) valid,
    required TResult Function(String message, String? code) invalid,
    required TResult Function() loading,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LicenseData data, String message)? valid,
    TResult? Function(String message, String? code)? invalid,
    TResult? Function()? loading,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LicenseData data, String message)? valid,
    TResult Function(String message, String? code)? invalid,
    TResult Function()? loading,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LicenseValid value) valid,
    required TResult Function(LicenseInvalid value) invalid,
    required TResult Function(LicenseLoading value) loading,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LicenseValid value)? valid,
    TResult? Function(LicenseInvalid value)? invalid,
    TResult? Function(LicenseLoading value)? loading,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LicenseValid value)? valid,
    TResult Function(LicenseInvalid value)? invalid,
    TResult Function(LicenseLoading value)? loading,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LicenseResultCopyWith<$Res> {
  factory $LicenseResultCopyWith(
    LicenseResult value,
    $Res Function(LicenseResult) then,
  ) = _$LicenseResultCopyWithImpl<$Res, LicenseResult>;
}

/// @nodoc
class _$LicenseResultCopyWithImpl<$Res, $Val extends LicenseResult>
    implements $LicenseResultCopyWith<$Res> {
  _$LicenseResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LicenseValidImplCopyWith<$Res> {
  factory _$$LicenseValidImplCopyWith(
    _$LicenseValidImpl value,
    $Res Function(_$LicenseValidImpl) then,
  ) = __$$LicenseValidImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LicenseData data, String message});

  $LicenseDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$LicenseValidImplCopyWithImpl<$Res>
    extends _$LicenseResultCopyWithImpl<$Res, _$LicenseValidImpl>
    implements _$$LicenseValidImplCopyWith<$Res> {
  __$$LicenseValidImplCopyWithImpl(
    _$LicenseValidImpl _value,
    $Res Function(_$LicenseValidImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? message = null}) {
    return _then(
      _$LicenseValidImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as LicenseData,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LicenseDataCopyWith<$Res> get data {
    return $LicenseDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value));
    });
  }
}

/// @nodoc

class _$LicenseValidImpl extends LicenseValid {
  const _$LicenseValidImpl({required this.data, this.message = 'الترخيص صالح'})
    : super._();

  @override
  final LicenseData data;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'LicenseResult.valid(data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseValidImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, data, message);

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseValidImplCopyWith<_$LicenseValidImpl> get copyWith =>
      __$$LicenseValidImplCopyWithImpl<_$LicenseValidImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LicenseData data, String message) valid,
    required TResult Function(String message, String? code) invalid,
    required TResult Function() loading,
  }) {
    return valid(data, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LicenseData data, String message)? valid,
    TResult? Function(String message, String? code)? invalid,
    TResult? Function()? loading,
  }) {
    return valid?.call(data, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LicenseData data, String message)? valid,
    TResult Function(String message, String? code)? invalid,
    TResult Function()? loading,
    required TResult orElse(),
  }) {
    if (valid != null) {
      return valid(data, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LicenseValid value) valid,
    required TResult Function(LicenseInvalid value) invalid,
    required TResult Function(LicenseLoading value) loading,
  }) {
    return valid(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LicenseValid value)? valid,
    TResult? Function(LicenseInvalid value)? invalid,
    TResult? Function(LicenseLoading value)? loading,
  }) {
    return valid?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LicenseValid value)? valid,
    TResult Function(LicenseInvalid value)? invalid,
    TResult Function(LicenseLoading value)? loading,
    required TResult orElse(),
  }) {
    if (valid != null) {
      return valid(this);
    }
    return orElse();
  }
}

abstract class LicenseValid extends LicenseResult {
  const factory LicenseValid({
    required final LicenseData data,
    final String message,
  }) = _$LicenseValidImpl;
  const LicenseValid._() : super._();

  LicenseData get data;
  String get message;

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LicenseValidImplCopyWith<_$LicenseValidImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LicenseInvalidImplCopyWith<$Res> {
  factory _$$LicenseInvalidImplCopyWith(
    _$LicenseInvalidImpl value,
    $Res Function(_$LicenseInvalidImpl) then,
  ) = __$$LicenseInvalidImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$LicenseInvalidImplCopyWithImpl<$Res>
    extends _$LicenseResultCopyWithImpl<$Res, _$LicenseInvalidImpl>
    implements _$$LicenseInvalidImplCopyWith<$Res> {
  __$$LicenseInvalidImplCopyWithImpl(
    _$LicenseInvalidImpl _value,
    $Res Function(_$LicenseInvalidImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$LicenseInvalidImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$LicenseInvalidImpl extends LicenseInvalid {
  const _$LicenseInvalidImpl({required this.message, this.code}) : super._();

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'LicenseResult.invalid(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseInvalidImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseInvalidImplCopyWith<_$LicenseInvalidImpl> get copyWith =>
      __$$LicenseInvalidImplCopyWithImpl<_$LicenseInvalidImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LicenseData data, String message) valid,
    required TResult Function(String message, String? code) invalid,
    required TResult Function() loading,
  }) {
    return invalid(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LicenseData data, String message)? valid,
    TResult? Function(String message, String? code)? invalid,
    TResult? Function()? loading,
  }) {
    return invalid?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LicenseData data, String message)? valid,
    TResult Function(String message, String? code)? invalid,
    TResult Function()? loading,
    required TResult orElse(),
  }) {
    if (invalid != null) {
      return invalid(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LicenseValid value) valid,
    required TResult Function(LicenseInvalid value) invalid,
    required TResult Function(LicenseLoading value) loading,
  }) {
    return invalid(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LicenseValid value)? valid,
    TResult? Function(LicenseInvalid value)? invalid,
    TResult? Function(LicenseLoading value)? loading,
  }) {
    return invalid?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LicenseValid value)? valid,
    TResult Function(LicenseInvalid value)? invalid,
    TResult Function(LicenseLoading value)? loading,
    required TResult orElse(),
  }) {
    if (invalid != null) {
      return invalid(this);
    }
    return orElse();
  }
}

abstract class LicenseInvalid extends LicenseResult {
  const factory LicenseInvalid({
    required final String message,
    final String? code,
  }) = _$LicenseInvalidImpl;
  const LicenseInvalid._() : super._();

  String get message;
  String? get code;

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LicenseInvalidImplCopyWith<_$LicenseInvalidImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LicenseLoadingImplCopyWith<$Res> {
  factory _$$LicenseLoadingImplCopyWith(
    _$LicenseLoadingImpl value,
    $Res Function(_$LicenseLoadingImpl) then,
  ) = __$$LicenseLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LicenseLoadingImplCopyWithImpl<$Res>
    extends _$LicenseResultCopyWithImpl<$Res, _$LicenseLoadingImpl>
    implements _$$LicenseLoadingImplCopyWith<$Res> {
  __$$LicenseLoadingImplCopyWithImpl(
    _$LicenseLoadingImpl _value,
    $Res Function(_$LicenseLoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LicenseResult
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LicenseLoadingImpl extends LicenseLoading {
  const _$LicenseLoadingImpl() : super._();

  @override
  String toString() {
    return 'LicenseResult.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LicenseLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LicenseData data, String message) valid,
    required TResult Function(String message, String? code) invalid,
    required TResult Function() loading,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LicenseData data, String message)? valid,
    TResult? Function(String message, String? code)? invalid,
    TResult? Function()? loading,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LicenseData data, String message)? valid,
    TResult Function(String message, String? code)? invalid,
    TResult Function()? loading,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LicenseValid value) valid,
    required TResult Function(LicenseInvalid value) invalid,
    required TResult Function(LicenseLoading value) loading,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LicenseValid value)? valid,
    TResult? Function(LicenseInvalid value)? invalid,
    TResult? Function(LicenseLoading value)? loading,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LicenseValid value)? valid,
    TResult Function(LicenseInvalid value)? invalid,
    TResult Function(LicenseLoading value)? loading,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class LicenseLoading extends LicenseResult {
  const factory LicenseLoading() = _$LicenseLoadingImpl;
  const LicenseLoading._() : super._();
}

LicenseServerResponse _$LicenseServerResponseFromJson(
  Map<String, dynamic> json,
) {
  return _LicenseServerResponse.fromJson(json);
}

/// @nodoc
mixin _$LicenseServerResponse {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  bool get valid => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  String? get customerName => throw _privateConstructorUsedError;
  bool get isAlreadyActivated => throw _privateConstructorUsedError;
  String? get activatedDeviceId =>
      throw _privateConstructorUsedError; // Sync credentials
  String? get clientId => throw _privateConstructorUsedError;
  String? get branchId => throw _privateConstructorUsedError;
  String? get syncToken => throw _privateConstructorUsedError;
  String? get merchantName =>
      throw _privateConstructorUsedError; // Sync settings
  int? get syncInterval => throw _privateConstructorUsedError;
  bool? get enableSync => throw _privateConstructorUsedError;
  bool? get enableOfflineMode => throw _privateConstructorUsedError;
  bool? get autoUpdate => throw _privateConstructorUsedError; // Features
  List<String>? get features => throw _privateConstructorUsedError;

  /// Serializes this LicenseServerResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LicenseServerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LicenseServerResponseCopyWith<LicenseServerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LicenseServerResponseCopyWith<$Res> {
  factory $LicenseServerResponseCopyWith(
    LicenseServerResponse value,
    $Res Function(LicenseServerResponse) then,
  ) = _$LicenseServerResponseCopyWithImpl<$Res, LicenseServerResponse>;
  @useResult
  $Res call({
    bool success,
    String message,
    bool valid,
    String? deviceId,
    String? expiryDate,
    String? customerName,
    bool isAlreadyActivated,
    String? activatedDeviceId,
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    int? syncInterval,
    bool? enableSync,
    bool? enableOfflineMode,
    bool? autoUpdate,
    List<String>? features,
  });
}

/// @nodoc
class _$LicenseServerResponseCopyWithImpl<
  $Res,
  $Val extends LicenseServerResponse
>
    implements $LicenseServerResponseCopyWith<$Res> {
  _$LicenseServerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LicenseServerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? valid = null,
    Object? deviceId = freezed,
    Object? expiryDate = freezed,
    Object? customerName = freezed,
    Object? isAlreadyActivated = null,
    Object? activatedDeviceId = freezed,
    Object? clientId = freezed,
    Object? branchId = freezed,
    Object? syncToken = freezed,
    Object? merchantName = freezed,
    Object? syncInterval = freezed,
    Object? enableSync = freezed,
    Object? enableOfflineMode = freezed,
    Object? autoUpdate = freezed,
    Object? features = freezed,
  }) {
    return _then(
      _value.copyWith(
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            valid: null == valid
                ? _value.valid
                : valid // ignore: cast_nullable_to_non_nullable
                      as bool,
            deviceId: freezed == deviceId
                ? _value.deviceId
                : deviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiryDate: freezed == expiryDate
                ? _value.expiryDate
                : expiryDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            customerName: freezed == customerName
                ? _value.customerName
                : customerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            isAlreadyActivated: null == isAlreadyActivated
                ? _value.isAlreadyActivated
                : isAlreadyActivated // ignore: cast_nullable_to_non_nullable
                      as bool,
            activatedDeviceId: freezed == activatedDeviceId
                ? _value.activatedDeviceId
                : activatedDeviceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            clientId: freezed == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String?,
            branchId: freezed == branchId
                ? _value.branchId
                : branchId // ignore: cast_nullable_to_non_nullable
                      as String?,
            syncToken: freezed == syncToken
                ? _value.syncToken
                : syncToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchantName: freezed == merchantName
                ? _value.merchantName
                : merchantName // ignore: cast_nullable_to_non_nullable
                      as String?,
            syncInterval: freezed == syncInterval
                ? _value.syncInterval
                : syncInterval // ignore: cast_nullable_to_non_nullable
                      as int?,
            enableSync: freezed == enableSync
                ? _value.enableSync
                : enableSync // ignore: cast_nullable_to_non_nullable
                      as bool?,
            enableOfflineMode: freezed == enableOfflineMode
                ? _value.enableOfflineMode
                : enableOfflineMode // ignore: cast_nullable_to_non_nullable
                      as bool?,
            autoUpdate: freezed == autoUpdate
                ? _value.autoUpdate
                : autoUpdate // ignore: cast_nullable_to_non_nullable
                      as bool?,
            features: freezed == features
                ? _value.features
                : features // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LicenseServerResponseImplCopyWith<$Res>
    implements $LicenseServerResponseCopyWith<$Res> {
  factory _$$LicenseServerResponseImplCopyWith(
    _$LicenseServerResponseImpl value,
    $Res Function(_$LicenseServerResponseImpl) then,
  ) = __$$LicenseServerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool success,
    String message,
    bool valid,
    String? deviceId,
    String? expiryDate,
    String? customerName,
    bool isAlreadyActivated,
    String? activatedDeviceId,
    String? clientId,
    String? branchId,
    String? syncToken,
    String? merchantName,
    int? syncInterval,
    bool? enableSync,
    bool? enableOfflineMode,
    bool? autoUpdate,
    List<String>? features,
  });
}

/// @nodoc
class __$$LicenseServerResponseImplCopyWithImpl<$Res>
    extends
        _$LicenseServerResponseCopyWithImpl<$Res, _$LicenseServerResponseImpl>
    implements _$$LicenseServerResponseImplCopyWith<$Res> {
  __$$LicenseServerResponseImplCopyWithImpl(
    _$LicenseServerResponseImpl _value,
    $Res Function(_$LicenseServerResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LicenseServerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? valid = null,
    Object? deviceId = freezed,
    Object? expiryDate = freezed,
    Object? customerName = freezed,
    Object? isAlreadyActivated = null,
    Object? activatedDeviceId = freezed,
    Object? clientId = freezed,
    Object? branchId = freezed,
    Object? syncToken = freezed,
    Object? merchantName = freezed,
    Object? syncInterval = freezed,
    Object? enableSync = freezed,
    Object? enableOfflineMode = freezed,
    Object? autoUpdate = freezed,
    Object? features = freezed,
  }) {
    return _then(
      _$LicenseServerResponseImpl(
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        valid: null == valid
            ? _value.valid
            : valid // ignore: cast_nullable_to_non_nullable
                  as bool,
        deviceId: freezed == deviceId
            ? _value.deviceId
            : deviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiryDate: freezed == expiryDate
            ? _value.expiryDate
            : expiryDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        customerName: freezed == customerName
            ? _value.customerName
            : customerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        isAlreadyActivated: null == isAlreadyActivated
            ? _value.isAlreadyActivated
            : isAlreadyActivated // ignore: cast_nullable_to_non_nullable
                  as bool,
        activatedDeviceId: freezed == activatedDeviceId
            ? _value.activatedDeviceId
            : activatedDeviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        clientId: freezed == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String?,
        branchId: freezed == branchId
            ? _value.branchId
            : branchId // ignore: cast_nullable_to_non_nullable
                  as String?,
        syncToken: freezed == syncToken
            ? _value.syncToken
            : syncToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchantName: freezed == merchantName
            ? _value.merchantName
            : merchantName // ignore: cast_nullable_to_non_nullable
                  as String?,
        syncInterval: freezed == syncInterval
            ? _value.syncInterval
            : syncInterval // ignore: cast_nullable_to_non_nullable
                  as int?,
        enableSync: freezed == enableSync
            ? _value.enableSync
            : enableSync // ignore: cast_nullable_to_non_nullable
                  as bool?,
        enableOfflineMode: freezed == enableOfflineMode
            ? _value.enableOfflineMode
            : enableOfflineMode // ignore: cast_nullable_to_non_nullable
                  as bool?,
        autoUpdate: freezed == autoUpdate
            ? _value.autoUpdate
            : autoUpdate // ignore: cast_nullable_to_non_nullable
                  as bool?,
        features: freezed == features
            ? _value._features
            : features // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LicenseServerResponseImpl implements _LicenseServerResponse {
  const _$LicenseServerResponseImpl({
    required this.success,
    required this.message,
    this.valid = false,
    this.deviceId,
    this.expiryDate,
    this.customerName,
    this.isAlreadyActivated = false,
    this.activatedDeviceId,
    this.clientId,
    this.branchId,
    this.syncToken,
    this.merchantName,
    this.syncInterval,
    this.enableSync,
    this.enableOfflineMode,
    this.autoUpdate,
    final List<String>? features,
  }) : _features = features;

  factory _$LicenseServerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LicenseServerResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final String message;
  @override
  @JsonKey()
  final bool valid;
  @override
  final String? deviceId;
  @override
  final String? expiryDate;
  @override
  final String? customerName;
  @override
  @JsonKey()
  final bool isAlreadyActivated;
  @override
  final String? activatedDeviceId;
  // Sync credentials
  @override
  final String? clientId;
  @override
  final String? branchId;
  @override
  final String? syncToken;
  @override
  final String? merchantName;
  // Sync settings
  @override
  final int? syncInterval;
  @override
  final bool? enableSync;
  @override
  final bool? enableOfflineMode;
  @override
  final bool? autoUpdate;
  // Features
  final List<String>? _features;
  // Features
  @override
  List<String>? get features {
    final value = _features;
    if (value == null) return null;
    if (_features is EqualUnmodifiableListView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'LicenseServerResponse(success: $success, message: $message, valid: $valid, deviceId: $deviceId, expiryDate: $expiryDate, customerName: $customerName, isAlreadyActivated: $isAlreadyActivated, activatedDeviceId: $activatedDeviceId, clientId: $clientId, branchId: $branchId, syncToken: $syncToken, merchantName: $merchantName, syncInterval: $syncInterval, enableSync: $enableSync, enableOfflineMode: $enableOfflineMode, autoUpdate: $autoUpdate, features: $features)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseServerResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.valid, valid) || other.valid == valid) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.isAlreadyActivated, isAlreadyActivated) ||
                other.isAlreadyActivated == isAlreadyActivated) &&
            (identical(other.activatedDeviceId, activatedDeviceId) ||
                other.activatedDeviceId == activatedDeviceId) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.syncToken, syncToken) ||
                other.syncToken == syncToken) &&
            (identical(other.merchantName, merchantName) ||
                other.merchantName == merchantName) &&
            (identical(other.syncInterval, syncInterval) ||
                other.syncInterval == syncInterval) &&
            (identical(other.enableSync, enableSync) ||
                other.enableSync == enableSync) &&
            (identical(other.enableOfflineMode, enableOfflineMode) ||
                other.enableOfflineMode == enableOfflineMode) &&
            (identical(other.autoUpdate, autoUpdate) ||
                other.autoUpdate == autoUpdate) &&
            const DeepCollectionEquality().equals(other._features, _features));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    success,
    message,
    valid,
    deviceId,
    expiryDate,
    customerName,
    isAlreadyActivated,
    activatedDeviceId,
    clientId,
    branchId,
    syncToken,
    merchantName,
    syncInterval,
    enableSync,
    enableOfflineMode,
    autoUpdate,
    const DeepCollectionEquality().hash(_features),
  );

  /// Create a copy of LicenseServerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseServerResponseImplCopyWith<_$LicenseServerResponseImpl>
  get copyWith =>
      __$$LicenseServerResponseImplCopyWithImpl<_$LicenseServerResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LicenseServerResponseImplToJson(this);
  }
}

abstract class _LicenseServerResponse implements LicenseServerResponse {
  const factory _LicenseServerResponse({
    required final bool success,
    required final String message,
    final bool valid,
    final String? deviceId,
    final String? expiryDate,
    final String? customerName,
    final bool isAlreadyActivated,
    final String? activatedDeviceId,
    final String? clientId,
    final String? branchId,
    final String? syncToken,
    final String? merchantName,
    final int? syncInterval,
    final bool? enableSync,
    final bool? enableOfflineMode,
    final bool? autoUpdate,
    final List<String>? features,
  }) = _$LicenseServerResponseImpl;

  factory _LicenseServerResponse.fromJson(Map<String, dynamic> json) =
      _$LicenseServerResponseImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  bool get valid;
  @override
  String? get deviceId;
  @override
  String? get expiryDate;
  @override
  String? get customerName;
  @override
  bool get isAlreadyActivated;
  @override
  String? get activatedDeviceId; // Sync credentials
  @override
  String? get clientId;
  @override
  String? get branchId;
  @override
  String? get syncToken;
  @override
  String? get merchantName; // Sync settings
  @override
  int? get syncInterval;
  @override
  bool? get enableSync;
  @override
  bool? get enableOfflineMode;
  @override
  bool? get autoUpdate; // Features
  @override
  List<String>? get features;

  /// Create a copy of LicenseServerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LicenseServerResponseImplCopyWith<_$LicenseServerResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
