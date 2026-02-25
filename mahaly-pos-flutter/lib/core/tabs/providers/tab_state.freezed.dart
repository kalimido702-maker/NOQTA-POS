// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tab_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TabState {
  List<AppTab> get tabs => throw _privateConstructorUsedError;
  String get activeTabId => throw _privateConstructorUsedError;
  int get refreshCounter => throw _privateConstructorUsedError;

  /// Create a copy of TabState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TabStateCopyWith<TabState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TabStateCopyWith<$Res> {
  factory $TabStateCopyWith(TabState value, $Res Function(TabState) then) =
      _$TabStateCopyWithImpl<$Res, TabState>;
  @useResult
  $Res call({List<AppTab> tabs, String activeTabId, int refreshCounter});
}

/// @nodoc
class _$TabStateCopyWithImpl<$Res, $Val extends TabState>
    implements $TabStateCopyWith<$Res> {
  _$TabStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TabState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tabs = null,
    Object? activeTabId = null,
    Object? refreshCounter = null,
  }) {
    return _then(
      _value.copyWith(
            tabs: null == tabs
                ? _value.tabs
                : tabs // ignore: cast_nullable_to_non_nullable
                      as List<AppTab>,
            activeTabId: null == activeTabId
                ? _value.activeTabId
                : activeTabId // ignore: cast_nullable_to_non_nullable
                      as String,
            refreshCounter: null == refreshCounter
                ? _value.refreshCounter
                : refreshCounter // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TabStateImplCopyWith<$Res>
    implements $TabStateCopyWith<$Res> {
  factory _$$TabStateImplCopyWith(
    _$TabStateImpl value,
    $Res Function(_$TabStateImpl) then,
  ) = __$$TabStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AppTab> tabs, String activeTabId, int refreshCounter});
}

/// @nodoc
class __$$TabStateImplCopyWithImpl<$Res>
    extends _$TabStateCopyWithImpl<$Res, _$TabStateImpl>
    implements _$$TabStateImplCopyWith<$Res> {
  __$$TabStateImplCopyWithImpl(
    _$TabStateImpl _value,
    $Res Function(_$TabStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TabState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tabs = null,
    Object? activeTabId = null,
    Object? refreshCounter = null,
  }) {
    return _then(
      _$TabStateImpl(
        tabs: null == tabs
            ? _value._tabs
            : tabs // ignore: cast_nullable_to_non_nullable
                  as List<AppTab>,
        activeTabId: null == activeTabId
            ? _value.activeTabId
            : activeTabId // ignore: cast_nullable_to_non_nullable
                  as String,
        refreshCounter: null == refreshCounter
            ? _value.refreshCounter
            : refreshCounter // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$TabStateImpl extends _TabState {
  const _$TabStateImpl({
    required final List<AppTab> tabs,
    required this.activeTabId,
    this.refreshCounter = 0,
  }) : _tabs = tabs,
       super._();

  final List<AppTab> _tabs;
  @override
  List<AppTab> get tabs {
    if (_tabs is EqualUnmodifiableListView) return _tabs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tabs);
  }

  @override
  final String activeTabId;
  @override
  @JsonKey()
  final int refreshCounter;

  @override
  String toString() {
    return 'TabState(tabs: $tabs, activeTabId: $activeTabId, refreshCounter: $refreshCounter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TabStateImpl &&
            const DeepCollectionEquality().equals(other._tabs, _tabs) &&
            (identical(other.activeTabId, activeTabId) ||
                other.activeTabId == activeTabId) &&
            (identical(other.refreshCounter, refreshCounter) ||
                other.refreshCounter == refreshCounter));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_tabs),
    activeTabId,
    refreshCounter,
  );

  /// Create a copy of TabState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TabStateImplCopyWith<_$TabStateImpl> get copyWith =>
      __$$TabStateImplCopyWithImpl<_$TabStateImpl>(this, _$identity);
}

abstract class _TabState extends TabState {
  const factory _TabState({
    required final List<AppTab> tabs,
    required final String activeTabId,
    final int refreshCounter,
  }) = _$TabStateImpl;
  const _TabState._() : super._();

  @override
  List<AppTab> get tabs;
  @override
  String get activeTabId;
  @override
  int get refreshCounter;

  /// Create a copy of TabState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TabStateImplCopyWith<_$TabStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
