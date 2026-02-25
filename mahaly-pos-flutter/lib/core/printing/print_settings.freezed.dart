// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PrintSettings _$PrintSettingsFromJson(Map<String, dynamic> json) {
  return _PrintSettings.fromJson(json);
}

/// @nodoc
mixin _$PrintSettings {
  String get id =>
      throw _privateConstructorUsedError; // Invoice printing settings
  PrintMode get invoicePrintMode => throw _privateConstructorUsedError;
  String? get invoicePrinterName => throw _privateConstructorUsedError;
  String? get invoicePrinterVendorId => throw _privateConstructorUsedError;
  String? get invoicePrinterProductId => throw _privateConstructorUsedError;
  PaperKind get invoicePaperWidth => throw _privateConstructorUsedError;
  int get invoiceCpl => throw _privateConstructorUsedError;
  bool get invoiceHasCutter => throw _privateConstructorUsedError;
  String? get invoiceEncoding =>
      throw _privateConstructorUsedError; // Barcode printing settings
  PrintMode get barcodePrintMode => throw _privateConstructorUsedError;
  String? get barcodePrinterName => throw _privateConstructorUsedError;
  String? get barcodePrinterVendorId => throw _privateConstructorUsedError;
  String? get barcodePrinterProductId => throw _privateConstructorUsedError;
  PaperKind get barcodePaperWidth => throw _privateConstructorUsedError;
  int get barcodeCpl => throw _privateConstructorUsedError;
  bool get barcodeHasCutter => throw _privateConstructorUsedError;
  String? get barcodeEncoding =>
      throw _privateConstructorUsedError; // Timestamps
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PrintSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintSettingsCopyWith<PrintSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintSettingsCopyWith<$Res> {
  factory $PrintSettingsCopyWith(
    PrintSettings value,
    $Res Function(PrintSettings) then,
  ) = _$PrintSettingsCopyWithImpl<$Res, PrintSettings>;
  @useResult
  $Res call({
    String id,
    PrintMode invoicePrintMode,
    String? invoicePrinterName,
    String? invoicePrinterVendorId,
    String? invoicePrinterProductId,
    PaperKind invoicePaperWidth,
    int invoiceCpl,
    bool invoiceHasCutter,
    String? invoiceEncoding,
    PrintMode barcodePrintMode,
    String? barcodePrinterName,
    String? barcodePrinterVendorId,
    String? barcodePrinterProductId,
    PaperKind barcodePaperWidth,
    int barcodeCpl,
    bool barcodeHasCutter,
    String? barcodeEncoding,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$PrintSettingsCopyWithImpl<$Res, $Val extends PrintSettings>
    implements $PrintSettingsCopyWith<$Res> {
  _$PrintSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoicePrintMode = null,
    Object? invoicePrinterName = freezed,
    Object? invoicePrinterVendorId = freezed,
    Object? invoicePrinterProductId = freezed,
    Object? invoicePaperWidth = null,
    Object? invoiceCpl = null,
    Object? invoiceHasCutter = null,
    Object? invoiceEncoding = freezed,
    Object? barcodePrintMode = null,
    Object? barcodePrinterName = freezed,
    Object? barcodePrinterVendorId = freezed,
    Object? barcodePrinterProductId = freezed,
    Object? barcodePaperWidth = null,
    Object? barcodeCpl = null,
    Object? barcodeHasCutter = null,
    Object? barcodeEncoding = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            invoicePrintMode: null == invoicePrintMode
                ? _value.invoicePrintMode
                : invoicePrintMode // ignore: cast_nullable_to_non_nullable
                      as PrintMode,
            invoicePrinterName: freezed == invoicePrinterName
                ? _value.invoicePrinterName
                : invoicePrinterName // ignore: cast_nullable_to_non_nullable
                      as String?,
            invoicePrinterVendorId: freezed == invoicePrinterVendorId
                ? _value.invoicePrinterVendorId
                : invoicePrinterVendorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            invoicePrinterProductId: freezed == invoicePrinterProductId
                ? _value.invoicePrinterProductId
                : invoicePrinterProductId // ignore: cast_nullable_to_non_nullable
                      as String?,
            invoicePaperWidth: null == invoicePaperWidth
                ? _value.invoicePaperWidth
                : invoicePaperWidth // ignore: cast_nullable_to_non_nullable
                      as PaperKind,
            invoiceCpl: null == invoiceCpl
                ? _value.invoiceCpl
                : invoiceCpl // ignore: cast_nullable_to_non_nullable
                      as int,
            invoiceHasCutter: null == invoiceHasCutter
                ? _value.invoiceHasCutter
                : invoiceHasCutter // ignore: cast_nullable_to_non_nullable
                      as bool,
            invoiceEncoding: freezed == invoiceEncoding
                ? _value.invoiceEncoding
                : invoiceEncoding // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcodePrintMode: null == barcodePrintMode
                ? _value.barcodePrintMode
                : barcodePrintMode // ignore: cast_nullable_to_non_nullable
                      as PrintMode,
            barcodePrinterName: freezed == barcodePrinterName
                ? _value.barcodePrinterName
                : barcodePrinterName // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcodePrinterVendorId: freezed == barcodePrinterVendorId
                ? _value.barcodePrinterVendorId
                : barcodePrinterVendorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcodePrinterProductId: freezed == barcodePrinterProductId
                ? _value.barcodePrinterProductId
                : barcodePrinterProductId // ignore: cast_nullable_to_non_nullable
                      as String?,
            barcodePaperWidth: null == barcodePaperWidth
                ? _value.barcodePaperWidth
                : barcodePaperWidth // ignore: cast_nullable_to_non_nullable
                      as PaperKind,
            barcodeCpl: null == barcodeCpl
                ? _value.barcodeCpl
                : barcodeCpl // ignore: cast_nullable_to_non_nullable
                      as int,
            barcodeHasCutter: null == barcodeHasCutter
                ? _value.barcodeHasCutter
                : barcodeHasCutter // ignore: cast_nullable_to_non_nullable
                      as bool,
            barcodeEncoding: freezed == barcodeEncoding
                ? _value.barcodeEncoding
                : barcodeEncoding // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintSettingsImplCopyWith<$Res>
    implements $PrintSettingsCopyWith<$Res> {
  factory _$$PrintSettingsImplCopyWith(
    _$PrintSettingsImpl value,
    $Res Function(_$PrintSettingsImpl) then,
  ) = __$$PrintSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    PrintMode invoicePrintMode,
    String? invoicePrinterName,
    String? invoicePrinterVendorId,
    String? invoicePrinterProductId,
    PaperKind invoicePaperWidth,
    int invoiceCpl,
    bool invoiceHasCutter,
    String? invoiceEncoding,
    PrintMode barcodePrintMode,
    String? barcodePrinterName,
    String? barcodePrinterVendorId,
    String? barcodePrinterProductId,
    PaperKind barcodePaperWidth,
    int barcodeCpl,
    bool barcodeHasCutter,
    String? barcodeEncoding,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PrintSettingsImplCopyWithImpl<$Res>
    extends _$PrintSettingsCopyWithImpl<$Res, _$PrintSettingsImpl>
    implements _$$PrintSettingsImplCopyWith<$Res> {
  __$$PrintSettingsImplCopyWithImpl(
    _$PrintSettingsImpl _value,
    $Res Function(_$PrintSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoicePrintMode = null,
    Object? invoicePrinterName = freezed,
    Object? invoicePrinterVendorId = freezed,
    Object? invoicePrinterProductId = freezed,
    Object? invoicePaperWidth = null,
    Object? invoiceCpl = null,
    Object? invoiceHasCutter = null,
    Object? invoiceEncoding = freezed,
    Object? barcodePrintMode = null,
    Object? barcodePrinterName = freezed,
    Object? barcodePrinterVendorId = freezed,
    Object? barcodePrinterProductId = freezed,
    Object? barcodePaperWidth = null,
    Object? barcodeCpl = null,
    Object? barcodeHasCutter = null,
    Object? barcodeEncoding = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PrintSettingsImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        invoicePrintMode: null == invoicePrintMode
            ? _value.invoicePrintMode
            : invoicePrintMode // ignore: cast_nullable_to_non_nullable
                  as PrintMode,
        invoicePrinterName: freezed == invoicePrinterName
            ? _value.invoicePrinterName
            : invoicePrinterName // ignore: cast_nullable_to_non_nullable
                  as String?,
        invoicePrinterVendorId: freezed == invoicePrinterVendorId
            ? _value.invoicePrinterVendorId
            : invoicePrinterVendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        invoicePrinterProductId: freezed == invoicePrinterProductId
            ? _value.invoicePrinterProductId
            : invoicePrinterProductId // ignore: cast_nullable_to_non_nullable
                  as String?,
        invoicePaperWidth: null == invoicePaperWidth
            ? _value.invoicePaperWidth
            : invoicePaperWidth // ignore: cast_nullable_to_non_nullable
                  as PaperKind,
        invoiceCpl: null == invoiceCpl
            ? _value.invoiceCpl
            : invoiceCpl // ignore: cast_nullable_to_non_nullable
                  as int,
        invoiceHasCutter: null == invoiceHasCutter
            ? _value.invoiceHasCutter
            : invoiceHasCutter // ignore: cast_nullable_to_non_nullable
                  as bool,
        invoiceEncoding: freezed == invoiceEncoding
            ? _value.invoiceEncoding
            : invoiceEncoding // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcodePrintMode: null == barcodePrintMode
            ? _value.barcodePrintMode
            : barcodePrintMode // ignore: cast_nullable_to_non_nullable
                  as PrintMode,
        barcodePrinterName: freezed == barcodePrinterName
            ? _value.barcodePrinterName
            : barcodePrinterName // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcodePrinterVendorId: freezed == barcodePrinterVendorId
            ? _value.barcodePrinterVendorId
            : barcodePrinterVendorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcodePrinterProductId: freezed == barcodePrinterProductId
            ? _value.barcodePrinterProductId
            : barcodePrinterProductId // ignore: cast_nullable_to_non_nullable
                  as String?,
        barcodePaperWidth: null == barcodePaperWidth
            ? _value.barcodePaperWidth
            : barcodePaperWidth // ignore: cast_nullable_to_non_nullable
                  as PaperKind,
        barcodeCpl: null == barcodeCpl
            ? _value.barcodeCpl
            : barcodeCpl // ignore: cast_nullable_to_non_nullable
                  as int,
        barcodeHasCutter: null == barcodeHasCutter
            ? _value.barcodeHasCutter
            : barcodeHasCutter // ignore: cast_nullable_to_non_nullable
                  as bool,
        barcodeEncoding: freezed == barcodeEncoding
            ? _value.barcodeEncoding
            : barcodeEncoding // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintSettingsImpl implements _PrintSettings {
  const _$PrintSettingsImpl({
    required this.id,
    this.invoicePrintMode = PrintMode.web,
    this.invoicePrinterName,
    this.invoicePrinterVendorId,
    this.invoicePrinterProductId,
    this.invoicePaperWidth = PaperKind.standard80mm,
    this.invoiceCpl = 48,
    this.invoiceHasCutter = true,
    this.invoiceEncoding,
    this.barcodePrintMode = PrintMode.web,
    this.barcodePrinterName,
    this.barcodePrinterVendorId,
    this.barcodePrinterProductId,
    this.barcodePaperWidth = PaperKind.small58mm,
    this.barcodeCpl = 32,
    this.barcodeHasCutter = true,
    this.barcodeEncoding,
    this.createdAt,
    this.updatedAt,
  });

  factory _$PrintSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintSettingsImplFromJson(json);

  @override
  final String id;
  // Invoice printing settings
  @override
  @JsonKey()
  final PrintMode invoicePrintMode;
  @override
  final String? invoicePrinterName;
  @override
  final String? invoicePrinterVendorId;
  @override
  final String? invoicePrinterProductId;
  @override
  @JsonKey()
  final PaperKind invoicePaperWidth;
  @override
  @JsonKey()
  final int invoiceCpl;
  @override
  @JsonKey()
  final bool invoiceHasCutter;
  @override
  final String? invoiceEncoding;
  // Barcode printing settings
  @override
  @JsonKey()
  final PrintMode barcodePrintMode;
  @override
  final String? barcodePrinterName;
  @override
  final String? barcodePrinterVendorId;
  @override
  final String? barcodePrinterProductId;
  @override
  @JsonKey()
  final PaperKind barcodePaperWidth;
  @override
  @JsonKey()
  final int barcodeCpl;
  @override
  @JsonKey()
  final bool barcodeHasCutter;
  @override
  final String? barcodeEncoding;
  // Timestamps
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PrintSettings(id: $id, invoicePrintMode: $invoicePrintMode, invoicePrinterName: $invoicePrinterName, invoicePrinterVendorId: $invoicePrinterVendorId, invoicePrinterProductId: $invoicePrinterProductId, invoicePaperWidth: $invoicePaperWidth, invoiceCpl: $invoiceCpl, invoiceHasCutter: $invoiceHasCutter, invoiceEncoding: $invoiceEncoding, barcodePrintMode: $barcodePrintMode, barcodePrinterName: $barcodePrinterName, barcodePrinterVendorId: $barcodePrinterVendorId, barcodePrinterProductId: $barcodePrinterProductId, barcodePaperWidth: $barcodePaperWidth, barcodeCpl: $barcodeCpl, barcodeHasCutter: $barcodeHasCutter, barcodeEncoding: $barcodeEncoding, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintSettingsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoicePrintMode, invoicePrintMode) ||
                other.invoicePrintMode == invoicePrintMode) &&
            (identical(other.invoicePrinterName, invoicePrinterName) ||
                other.invoicePrinterName == invoicePrinterName) &&
            (identical(other.invoicePrinterVendorId, invoicePrinterVendorId) ||
                other.invoicePrinterVendorId == invoicePrinterVendorId) &&
            (identical(
                  other.invoicePrinterProductId,
                  invoicePrinterProductId,
                ) ||
                other.invoicePrinterProductId == invoicePrinterProductId) &&
            (identical(other.invoicePaperWidth, invoicePaperWidth) ||
                other.invoicePaperWidth == invoicePaperWidth) &&
            (identical(other.invoiceCpl, invoiceCpl) ||
                other.invoiceCpl == invoiceCpl) &&
            (identical(other.invoiceHasCutter, invoiceHasCutter) ||
                other.invoiceHasCutter == invoiceHasCutter) &&
            (identical(other.invoiceEncoding, invoiceEncoding) ||
                other.invoiceEncoding == invoiceEncoding) &&
            (identical(other.barcodePrintMode, barcodePrintMode) ||
                other.barcodePrintMode == barcodePrintMode) &&
            (identical(other.barcodePrinterName, barcodePrinterName) ||
                other.barcodePrinterName == barcodePrinterName) &&
            (identical(other.barcodePrinterVendorId, barcodePrinterVendorId) ||
                other.barcodePrinterVendorId == barcodePrinterVendorId) &&
            (identical(
                  other.barcodePrinterProductId,
                  barcodePrinterProductId,
                ) ||
                other.barcodePrinterProductId == barcodePrinterProductId) &&
            (identical(other.barcodePaperWidth, barcodePaperWidth) ||
                other.barcodePaperWidth == barcodePaperWidth) &&
            (identical(other.barcodeCpl, barcodeCpl) ||
                other.barcodeCpl == barcodeCpl) &&
            (identical(other.barcodeHasCutter, barcodeHasCutter) ||
                other.barcodeHasCutter == barcodeHasCutter) &&
            (identical(other.barcodeEncoding, barcodeEncoding) ||
                other.barcodeEncoding == barcodeEncoding) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    invoicePrintMode,
    invoicePrinterName,
    invoicePrinterVendorId,
    invoicePrinterProductId,
    invoicePaperWidth,
    invoiceCpl,
    invoiceHasCutter,
    invoiceEncoding,
    barcodePrintMode,
    barcodePrinterName,
    barcodePrinterVendorId,
    barcodePrinterProductId,
    barcodePaperWidth,
    barcodeCpl,
    barcodeHasCutter,
    barcodeEncoding,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of PrintSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintSettingsImplCopyWith<_$PrintSettingsImpl> get copyWith =>
      __$$PrintSettingsImplCopyWithImpl<_$PrintSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintSettingsImplToJson(this);
  }
}

abstract class _PrintSettings implements PrintSettings {
  const factory _PrintSettings({
    required final String id,
    final PrintMode invoicePrintMode,
    final String? invoicePrinterName,
    final String? invoicePrinterVendorId,
    final String? invoicePrinterProductId,
    final PaperKind invoicePaperWidth,
    final int invoiceCpl,
    final bool invoiceHasCutter,
    final String? invoiceEncoding,
    final PrintMode barcodePrintMode,
    final String? barcodePrinterName,
    final String? barcodePrinterVendorId,
    final String? barcodePrinterProductId,
    final PaperKind barcodePaperWidth,
    final int barcodeCpl,
    final bool barcodeHasCutter,
    final String? barcodeEncoding,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$PrintSettingsImpl;

  factory _PrintSettings.fromJson(Map<String, dynamic> json) =
      _$PrintSettingsImpl.fromJson;

  @override
  String get id; // Invoice printing settings
  @override
  PrintMode get invoicePrintMode;
  @override
  String? get invoicePrinterName;
  @override
  String? get invoicePrinterVendorId;
  @override
  String? get invoicePrinterProductId;
  @override
  PaperKind get invoicePaperWidth;
  @override
  int get invoiceCpl;
  @override
  bool get invoiceHasCutter;
  @override
  String? get invoiceEncoding; // Barcode printing settings
  @override
  PrintMode get barcodePrintMode;
  @override
  String? get barcodePrinterName;
  @override
  String? get barcodePrinterVendorId;
  @override
  String? get barcodePrinterProductId;
  @override
  PaperKind get barcodePaperWidth;
  @override
  int get barcodeCpl;
  @override
  bool get barcodeHasCutter;
  @override
  String? get barcodeEncoding; // Timestamps
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of PrintSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintSettingsImplCopyWith<_$PrintSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
