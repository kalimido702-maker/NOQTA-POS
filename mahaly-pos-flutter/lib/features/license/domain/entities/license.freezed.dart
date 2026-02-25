// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'license.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

License _$LicenseFromJson(Map<String, dynamic> json) {
  return _License.fromJson(json);
}

/// @nodoc
mixin _$License {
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

  /// Serializes this License to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of License
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LicenseCopyWith<License> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LicenseCopyWith<$Res> {
  factory $LicenseCopyWith(License value, $Res Function(License) then) =
      _$LicenseCopyWithImpl<$Res, License>;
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
class _$LicenseCopyWithImpl<$Res, $Val extends License>
    implements $LicenseCopyWith<$Res> {
  _$LicenseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of License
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
abstract class _$$LicenseImplCopyWith<$Res> implements $LicenseCopyWith<$Res> {
  factory _$$LicenseImplCopyWith(
    _$LicenseImpl value,
    $Res Function(_$LicenseImpl) then,
  ) = __$$LicenseImplCopyWithImpl<$Res>;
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
class __$$LicenseImplCopyWithImpl<$Res>
    extends _$LicenseCopyWithImpl<$Res, _$LicenseImpl>
    implements _$$LicenseImplCopyWith<$Res> {
  __$$LicenseImplCopyWithImpl(
    _$LicenseImpl _value,
    $Res Function(_$LicenseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of License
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
      _$LicenseImpl(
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
class _$LicenseImpl implements _License {
  const _$LicenseImpl({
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

  factory _$LicenseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LicenseImplFromJson(json);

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
    return 'License(licenseKey: $licenseKey, deviceId: $deviceId, activationDate: $activationDate, expiryDate: $expiryDate, customerName: $customerName, features: $features, maxDevices: $maxDevices, lastOnlineCheck: $lastOnlineCheck, serverValidated: $serverValidated, clientId: $clientId, branchId: $branchId, syncToken: $syncToken, merchantName: $merchantName, syncInterval: $syncInterval, enableSync: $enableSync, enableOfflineMode: $enableOfflineMode, autoUpdate: $autoUpdate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseImpl &&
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

  /// Create a copy of License
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseImplCopyWith<_$LicenseImpl> get copyWith =>
      __$$LicenseImplCopyWithImpl<_$LicenseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LicenseImplToJson(this);
  }
}

abstract class _License implements License {
  const factory _License({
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
  }) = _$LicenseImpl;

  factory _License.fromJson(Map<String, dynamic> json) = _$LicenseImpl.fromJson;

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

  /// Create a copy of License
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LicenseImplCopyWith<_$LicenseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
