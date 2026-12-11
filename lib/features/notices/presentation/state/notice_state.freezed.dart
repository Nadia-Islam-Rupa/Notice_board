// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$NoticeActionError {
  NoticeActionType get type => throw _privateConstructorUsedError;
  int get sequence => throw _privateConstructorUsedError;
  String? get noticeId => throw _privateConstructorUsedError;

  /// Create a copy of NoticeActionError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticeActionErrorCopyWith<NoticeActionError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeActionErrorCopyWith<$Res> {
  factory $NoticeActionErrorCopyWith(
    NoticeActionError value,
    $Res Function(NoticeActionError) then,
  ) = _$NoticeActionErrorCopyWithImpl<$Res, NoticeActionError>;
  @useResult
  $Res call({NoticeActionType type, int sequence, String? noticeId});
}

/// @nodoc
class _$NoticeActionErrorCopyWithImpl<$Res, $Val extends NoticeActionError>
    implements $NoticeActionErrorCopyWith<$Res> {
  _$NoticeActionErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticeActionError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? sequence = null,
    Object? noticeId = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as NoticeActionType,
            sequence: null == sequence
                ? _value.sequence
                : sequence // ignore: cast_nullable_to_non_nullable
                      as int,
            noticeId: freezed == noticeId
                ? _value.noticeId
                : noticeId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NoticeActionErrorImplCopyWith<$Res>
    implements $NoticeActionErrorCopyWith<$Res> {
  factory _$$NoticeActionErrorImplCopyWith(
    _$NoticeActionErrorImpl value,
    $Res Function(_$NoticeActionErrorImpl) then,
  ) = __$$NoticeActionErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({NoticeActionType type, int sequence, String? noticeId});
}

/// @nodoc
class __$$NoticeActionErrorImplCopyWithImpl<$Res>
    extends _$NoticeActionErrorCopyWithImpl<$Res, _$NoticeActionErrorImpl>
    implements _$$NoticeActionErrorImplCopyWith<$Res> {
  __$$NoticeActionErrorImplCopyWithImpl(
    _$NoticeActionErrorImpl _value,
    $Res Function(_$NoticeActionErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NoticeActionError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? sequence = null,
    Object? noticeId = freezed,
  }) {
    return _then(
      _$NoticeActionErrorImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as NoticeActionType,
        sequence: null == sequence
            ? _value.sequence
            : sequence // ignore: cast_nullable_to_non_nullable
                  as int,
        noticeId: freezed == noticeId
            ? _value.noticeId
            : noticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$NoticeActionErrorImpl implements _NoticeActionError {
  const _$NoticeActionErrorImpl({
    required this.type,
    required this.sequence,
    this.noticeId,
  });

  @override
  final NoticeActionType type;
  @override
  final int sequence;
  @override
  final String? noticeId;

  @override
  String toString() {
    return 'NoticeActionError(type: $type, sequence: $sequence, noticeId: $noticeId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeActionErrorImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.noticeId, noticeId) ||
                other.noticeId == noticeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type, sequence, noticeId);

  /// Create a copy of NoticeActionError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeActionErrorImplCopyWith<_$NoticeActionErrorImpl> get copyWith =>
      __$$NoticeActionErrorImplCopyWithImpl<_$NoticeActionErrorImpl>(
        this,
        _$identity,
      );
}

abstract class _NoticeActionError implements NoticeActionError {
  const factory _NoticeActionError({
    required final NoticeActionType type,
    required final int sequence,
    final String? noticeId,
  }) = _$NoticeActionErrorImpl;

  @override
  NoticeActionType get type;
  @override
  int get sequence;
  @override
  String? get noticeId;

  /// Create a copy of NoticeActionError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticeActionErrorImplCopyWith<_$NoticeActionErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NoticeState {
  List<Notice> get notices => throw _privateConstructorUsedError;
  DateTime? get serverTime => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isRefreshing => throw _privateConstructorUsedError;
  bool get hasLoadError => throw _privateConstructorUsedError;
  NoticeFilter get selectedFilter => throw _privateConstructorUsedError;
  NoticeCategory? get selectedCategory => throw _privateConstructorUsedError;
  String? get expandedNoticeId => throw _privateConstructorUsedError;
  Set<String> get pendingNoticeIds => throw _privateConstructorUsedError;
  bool get isBulkMarking => throw _privateConstructorUsedError;
  NoticeActionError? get actionError => throw _privateConstructorUsedError;

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticeStateCopyWith<NoticeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeStateCopyWith<$Res> {
  factory $NoticeStateCopyWith(
    NoticeState value,
    $Res Function(NoticeState) then,
  ) = _$NoticeStateCopyWithImpl<$Res, NoticeState>;
  @useResult
  $Res call({
    List<Notice> notices,
    DateTime? serverTime,
    bool isLoading,
    bool isRefreshing,
    bool hasLoadError,
    NoticeFilter selectedFilter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    Set<String> pendingNoticeIds,
    bool isBulkMarking,
    NoticeActionError? actionError,
  });

  $NoticeActionErrorCopyWith<$Res>? get actionError;
}

/// @nodoc
class _$NoticeStateCopyWithImpl<$Res, $Val extends NoticeState>
    implements $NoticeStateCopyWith<$Res> {
  _$NoticeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? serverTime = freezed,
    Object? isLoading = null,
    Object? isRefreshing = null,
    Object? hasLoadError = null,
    Object? selectedFilter = null,
    Object? selectedCategory = freezed,
    Object? expandedNoticeId = freezed,
    Object? pendingNoticeIds = null,
    Object? isBulkMarking = null,
    Object? actionError = freezed,
  }) {
    return _then(
      _value.copyWith(
            notices: null == notices
                ? _value.notices
                : notices // ignore: cast_nullable_to_non_nullable
                      as List<Notice>,
            serverTime: freezed == serverTime
                ? _value.serverTime
                : serverTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isRefreshing: null == isRefreshing
                ? _value.isRefreshing
                : isRefreshing // ignore: cast_nullable_to_non_nullable
                      as bool,
            hasLoadError: null == hasLoadError
                ? _value.hasLoadError
                : hasLoadError // ignore: cast_nullable_to_non_nullable
                      as bool,
            selectedFilter: null == selectedFilter
                ? _value.selectedFilter
                : selectedFilter // ignore: cast_nullable_to_non_nullable
                      as NoticeFilter,
            selectedCategory: freezed == selectedCategory
                ? _value.selectedCategory
                : selectedCategory // ignore: cast_nullable_to_non_nullable
                      as NoticeCategory?,
            expandedNoticeId: freezed == expandedNoticeId
                ? _value.expandedNoticeId
                : expandedNoticeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            pendingNoticeIds: null == pendingNoticeIds
                ? _value.pendingNoticeIds
                : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            isBulkMarking: null == isBulkMarking
                ? _value.isBulkMarking
                : isBulkMarking // ignore: cast_nullable_to_non_nullable
                      as bool,
            actionError: freezed == actionError
                ? _value.actionError
                : actionError // ignore: cast_nullable_to_non_nullable
                      as NoticeActionError?,
          )
          as $Val,
    );
  }

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NoticeActionErrorCopyWith<$Res>? get actionError {
    if (_value.actionError == null) {
      return null;
    }

    return $NoticeActionErrorCopyWith<$Res>(_value.actionError!, (value) {
      return _then(_value.copyWith(actionError: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NoticeStateImplCopyWith<$Res>
    implements $NoticeStateCopyWith<$Res> {
  factory _$$NoticeStateImplCopyWith(
    _$NoticeStateImpl value,
    $Res Function(_$NoticeStateImpl) then,
  ) = __$$NoticeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<Notice> notices,
    DateTime? serverTime,
    bool isLoading,
    bool isRefreshing,
    bool hasLoadError,
    NoticeFilter selectedFilter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    Set<String> pendingNoticeIds,
    bool isBulkMarking,
    NoticeActionError? actionError,
  });

  @override
  $NoticeActionErrorCopyWith<$Res>? get actionError;
}

/// @nodoc
class __$$NoticeStateImplCopyWithImpl<$Res>
    extends _$NoticeStateCopyWithImpl<$Res, _$NoticeStateImpl>
    implements _$$NoticeStateImplCopyWith<$Res> {
  __$$NoticeStateImplCopyWithImpl(
    _$NoticeStateImpl _value,
    $Res Function(_$NoticeStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notices = null,
    Object? serverTime = freezed,
    Object? isLoading = null,
    Object? isRefreshing = null,
    Object? hasLoadError = null,
    Object? selectedFilter = null,
    Object? selectedCategory = freezed,
    Object? expandedNoticeId = freezed,
    Object? pendingNoticeIds = null,
    Object? isBulkMarking = null,
    Object? actionError = freezed,
  }) {
    return _then(
      _$NoticeStateImpl(
        notices: null == notices
            ? _value._notices
            : notices // ignore: cast_nullable_to_non_nullable
                  as List<Notice>,
        serverTime: freezed == serverTime
            ? _value.serverTime
            : serverTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isRefreshing: null == isRefreshing
            ? _value.isRefreshing
            : isRefreshing // ignore: cast_nullable_to_non_nullable
                  as bool,
        hasLoadError: null == hasLoadError
            ? _value.hasLoadError
            : hasLoadError // ignore: cast_nullable_to_non_nullable
                  as bool,
        selectedFilter: null == selectedFilter
            ? _value.selectedFilter
            : selectedFilter // ignore: cast_nullable_to_non_nullable
                  as NoticeFilter,
        selectedCategory: freezed == selectedCategory
            ? _value.selectedCategory
            : selectedCategory // ignore: cast_nullable_to_non_nullable
                  as NoticeCategory?,
        expandedNoticeId: freezed == expandedNoticeId
            ? _value.expandedNoticeId
            : expandedNoticeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        pendingNoticeIds: null == pendingNoticeIds
            ? _value._pendingNoticeIds
            : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        isBulkMarking: null == isBulkMarking
            ? _value.isBulkMarking
            : isBulkMarking // ignore: cast_nullable_to_non_nullable
                  as bool,
        actionError: freezed == actionError
            ? _value.actionError
            : actionError // ignore: cast_nullable_to_non_nullable
                  as NoticeActionError?,
      ),
    );
  }
}

/// @nodoc

class _$NoticeStateImpl extends _NoticeState {
  const _$NoticeStateImpl({
    final List<Notice> notices = const [],
    this.serverTime,
    this.isLoading = true,
    this.isRefreshing = false,
    this.hasLoadError = false,
    this.selectedFilter = NoticeFilter.all,
    this.selectedCategory,
    this.expandedNoticeId,
    final Set<String> pendingNoticeIds = const <String>{},
    this.isBulkMarking = false,
    this.actionError,
  }) : _notices = notices,
       _pendingNoticeIds = pendingNoticeIds,
       super._();

  final List<Notice> _notices;
  @override
  @JsonKey()
  List<Notice> get notices {
    if (_notices is EqualUnmodifiableListView) return _notices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notices);
  }

  @override
  final DateTime? serverTime;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isRefreshing;
  @override
  @JsonKey()
  final bool hasLoadError;
  @override
  @JsonKey()
  final NoticeFilter selectedFilter;
  @override
  final NoticeCategory? selectedCategory;
  @override
  final String? expandedNoticeId;
  final Set<String> _pendingNoticeIds;
  @override
  @JsonKey()
  Set<String> get pendingNoticeIds {
    if (_pendingNoticeIds is EqualUnmodifiableSetView) return _pendingNoticeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_pendingNoticeIds);
  }

  @override
  @JsonKey()
  final bool isBulkMarking;
  @override
  final NoticeActionError? actionError;

  @override
  String toString() {
    return 'NoticeState(notices: $notices, serverTime: $serverTime, isLoading: $isLoading, isRefreshing: $isRefreshing, hasLoadError: $hasLoadError, selectedFilter: $selectedFilter, selectedCategory: $selectedCategory, expandedNoticeId: $expandedNoticeId, pendingNoticeIds: $pendingNoticeIds, isBulkMarking: $isBulkMarking, actionError: $actionError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeStateImpl &&
            const DeepCollectionEquality().equals(other._notices, _notices) &&
            (identical(other.serverTime, serverTime) ||
                other.serverTime == serverTime) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isRefreshing, isRefreshing) ||
                other.isRefreshing == isRefreshing) &&
            (identical(other.hasLoadError, hasLoadError) ||
                other.hasLoadError == hasLoadError) &&
            (identical(other.selectedFilter, selectedFilter) ||
                other.selectedFilter == selectedFilter) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.expandedNoticeId, expandedNoticeId) ||
                other.expandedNoticeId == expandedNoticeId) &&
            const DeepCollectionEquality().equals(
              other._pendingNoticeIds,
              _pendingNoticeIds,
            ) &&
            (identical(other.isBulkMarking, isBulkMarking) ||
                other.isBulkMarking == isBulkMarking) &&
            (identical(other.actionError, actionError) ||
                other.actionError == actionError));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_notices),
    serverTime,
    isLoading,
    isRefreshing,
    hasLoadError,
    selectedFilter,
    selectedCategory,
    expandedNoticeId,
    const DeepCollectionEquality().hash(_pendingNoticeIds),
    isBulkMarking,
    actionError,
  );

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeStateImplCopyWith<_$NoticeStateImpl> get copyWith =>
      __$$NoticeStateImplCopyWithImpl<_$NoticeStateImpl>(this, _$identity);
}

abstract class _NoticeState extends NoticeState {
  const factory _NoticeState({
    final List<Notice> notices,
    final DateTime? serverTime,
    final bool isLoading,
    final bool isRefreshing,
    final bool hasLoadError,
    final NoticeFilter selectedFilter,
    final NoticeCategory? selectedCategory,
    final String? expandedNoticeId,
    final Set<String> pendingNoticeIds,
    final bool isBulkMarking,
    final NoticeActionError? actionError,
  }) = _$NoticeStateImpl;
  const _NoticeState._() : super._();

  @override
  List<Notice> get notices;
  @override
  DateTime? get serverTime;
  @override
  bool get isLoading;
  @override
  bool get isRefreshing;
  @override
  bool get hasLoadError;
  @override
  NoticeFilter get selectedFilter;
  @override
  NoticeCategory? get selectedCategory;
  @override
  String? get expandedNoticeId;
  @override
  Set<String> get pendingNoticeIds;
  @override
  bool get isBulkMarking;
  @override
  NoticeActionError? get actionError;

  /// Create a copy of NoticeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticeStateImplCopyWith<_$NoticeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
