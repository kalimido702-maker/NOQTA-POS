// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AppTab {
  String get id => throw _privateConstructorUsedError;
  String get path => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  IconData get icon => throw _privateConstructorUsedError;
  bool get closeable => throw _privateConstructorUsedError;

  /// Create a copy of AppTab
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppTabCopyWith<AppTab> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppTabCopyWith<$Res> {
  factory $AppTabCopyWith(AppTab value, $Res Function(AppTab) then) =
      _$AppTabCopyWithImpl<$Res, AppTab>;
  @useResult
  $Res call({
    String id,
    String path,
    String title,
    IconData icon,
    bool closeable,
  });
}

/// @nodoc
class _$AppTabCopyWithImpl<$Res, $Val extends AppTab>
    implements $AppTabCopyWith<$Res> {
  _$AppTabCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppTab
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? title = null,
    Object? icon = null,
    Object? closeable = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            path: null == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as IconData,
            closeable: null == closeable
                ? _value.closeable
                : closeable // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppTabImplCopyWith<$Res> implements $AppTabCopyWith<$Res> {
  factory _$$AppTabImplCopyWith(
    _$AppTabImpl value,
    $Res Function(_$AppTabImpl) then,
  ) = __$$AppTabImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String path,
    String title,
    IconData icon,
    bool closeable,
  });
}

/// @nodoc
class __$$AppTabImplCopyWithImpl<$Res>
    extends _$AppTabCopyWithImpl<$Res, _$AppTabImpl>
    implements _$$AppTabImplCopyWith<$Res> {
  __$$AppTabImplCopyWithImpl(
    _$AppTabImpl _value,
    $Res Function(_$AppTabImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppTab
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? path = null,
    Object? title = null,
    Object? icon = null,
    Object? closeable = null,
  }) {
    return _then(
      _$AppTabImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        path: null == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as IconData,
        closeable: null == closeable
            ? _value.closeable
            : closeable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$AppTabImpl extends _AppTab {
  const _$AppTabImpl({
    required this.id,
    required this.path,
    required this.title,
    required this.icon,
    this.closeable = true,
  }) : super._();

  @override
  final String id;
  @override
  final String path;
  @override
  final String title;
  @override
  final IconData icon;
  @override
  @JsonKey()
  final bool closeable;

  @override
  String toString() {
    return 'AppTab(id: $id, path: $path, title: $title, icon: $icon, closeable: $closeable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppTabImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.closeable, closeable) ||
                other.closeable == closeable));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, path, title, icon, closeable);

  /// Create a copy of AppTab
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppTabImplCopyWith<_$AppTabImpl> get copyWith =>
      __$$AppTabImplCopyWithImpl<_$AppTabImpl>(this, _$identity);
}

abstract class _AppTab extends AppTab {
  const factory _AppTab({
    required final String id,
    required final String path,
    required final String title,
    required final IconData icon,
    final bool closeable,
  }) = _$AppTabImpl;
  const _AppTab._() : super._();

  @override
  String get id;
  @override
  String get path;
  @override
  String get title;
  @override
  IconData get icon;
  @override
  bool get closeable;

  /// Create a copy of AppTab
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppTabImplCopyWith<_$AppTabImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
