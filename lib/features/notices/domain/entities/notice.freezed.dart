// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Notice {
  String get id => throw _privateConstructorUsedError;
  NoticeCategory get category => throw _privateConstructorUsedError;
  String get titleEn => throw _privateConstructorUsedError;
  String get titleBn => throw _privateConstructorUsedError;
  String get bodyEn => throw _privateConstructorUsedError;
  String get bodyBn => throw _privateConstructorUsedError;
  DateTime get publishedAt => throw _privateConstructorUsedError;
  bool get isRead => throw _privateConstructorUsedError;
  String? get attachmentUrl => throw _privateConstructorUsedError;

  /// Create a copy of Notice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NoticeCopyWith<Notice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NoticeCopyWith<$Res> {
  factory $NoticeCopyWith(Notice value, $Res Function(Notice) then) =
      _$NoticeCopyWithImpl<$Res, Notice>;
  @useResult
  $Res call({
    String id,
    NoticeCategory category,
    String titleEn,
    String titleBn,
    String bodyEn,
    String bodyBn,
    DateTime publishedAt,
    bool isRead,
    String? attachmentUrl,
  });
}

/// @nodoc
class _$NoticeCopyWithImpl<$Res, $Val extends Notice>
    implements $NoticeCopyWith<$Res> {
  _$NoticeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Notice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? titleEn = null,
    Object? titleBn = null,
    Object? bodyEn = null,
    Object? bodyBn = null,
    Object? publishedAt = null,
    Object? isRead = null,
    Object? attachmentUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as NoticeCategory,
            titleEn: null == titleEn
                ? _value.titleEn
                : titleEn // ignore: cast_nullable_to_non_nullable
                      as String,
            titleBn: null == titleBn
                ? _value.titleBn
                : titleBn // ignore: cast_nullable_to_non_nullable
                      as String,
            bodyEn: null == bodyEn
                ? _value.bodyEn
                : bodyEn // ignore: cast_nullable_to_non_nullable
                      as String,
            bodyBn: null == bodyBn
                ? _value.bodyBn
                : bodyBn // ignore: cast_nullable_to_non_nullable
                      as String,
            publishedAt: null == publishedAt
                ? _value.publishedAt
                : publishedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            isRead: null == isRead
                ? _value.isRead
                : isRead // ignore: cast_nullable_to_non_nullable
                      as bool,
            attachmentUrl: freezed == attachmentUrl
                ? _value.attachmentUrl
                : attachmentUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NoticeImplCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory _$$NoticeImplCopyWith(
    _$NoticeImpl value,
    $Res Function(_$NoticeImpl) then,
  ) = __$$NoticeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    NoticeCategory category,
    String titleEn,
    String titleBn,
    String bodyEn,
    String bodyBn,
    DateTime publishedAt,
    bool isRead,
    String? attachmentUrl,
  });
}

/// @nodoc
class __$$NoticeImplCopyWithImpl<$Res>
    extends _$NoticeCopyWithImpl<$Res, _$NoticeImpl>
    implements _$$NoticeImplCopyWith<$Res> {
  __$$NoticeImplCopyWithImpl(
    _$NoticeImpl _value,
    $Res Function(_$NoticeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Notice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? titleEn = null,
    Object? titleBn = null,
    Object? bodyEn = null,
    Object? bodyBn = null,
    Object? publishedAt = null,
    Object? isRead = null,
    Object? attachmentUrl = freezed,
  }) {
    return _then(
      _$NoticeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as NoticeCategory,
        titleEn: null == titleEn
            ? _value.titleEn
            : titleEn // ignore: cast_nullable_to_non_nullable
                  as String,
        titleBn: null == titleBn
            ? _value.titleBn
            : titleBn // ignore: cast_nullable_to_non_nullable
                  as String,
        bodyEn: null == bodyEn
            ? _value.bodyEn
            : bodyEn // ignore: cast_nullable_to_non_nullable
                  as String,
        bodyBn: null == bodyBn
            ? _value.bodyBn
            : bodyBn // ignore: cast_nullable_to_non_nullable
                  as String,
        publishedAt: null == publishedAt
            ? _value.publishedAt
            : publishedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        isRead: null == isRead
            ? _value.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        attachmentUrl: freezed == attachmentUrl
            ? _value.attachmentUrl
            : attachmentUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$NoticeImpl extends _Notice {
  const _$NoticeImpl({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
    this.attachmentUrl,
  }) : super._();

  @override
  final String id;
  @override
  final NoticeCategory category;
  @override
  final String titleEn;
  @override
  final String titleBn;
  @override
  final String bodyEn;
  @override
  final String bodyBn;
  @override
  final DateTime publishedAt;
  @override
  final bool isRead;
  @override
  final String? attachmentUrl;

  @override
  String toString() {
    return 'Notice(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NoticeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.titleEn, titleEn) || other.titleEn == titleEn) &&
            (identical(other.titleBn, titleBn) || other.titleBn == titleBn) &&
            (identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn) &&
            (identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.attachmentUrl, attachmentUrl) ||
                other.attachmentUrl == attachmentUrl));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    category,
    titleEn,
    titleBn,
    bodyEn,
    bodyBn,
    publishedAt,
    isRead,
    attachmentUrl,
  );

  /// Create a copy of Notice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NoticeImplCopyWith<_$NoticeImpl> get copyWith =>
      __$$NoticeImplCopyWithImpl<_$NoticeImpl>(this, _$identity);
}

abstract class _Notice extends Notice {
  const factory _Notice({
    required final String id,
    required final NoticeCategory category,
    required final String titleEn,
    required final String titleBn,
    required final String bodyEn,
    required final String bodyBn,
    required final DateTime publishedAt,
    required final bool isRead,
    final String? attachmentUrl,
  }) = _$NoticeImpl;
  const _Notice._() : super._();

  @override
  String get id;
  @override
  NoticeCategory get category;
  @override
  String get titleEn;
  @override
  String get titleBn;
  @override
  String get bodyEn;
  @override
  String get bodyBn;
  @override
  DateTime get publishedAt;
  @override
  bool get isRead;
  @override
  String? get attachmentUrl;

  /// Create a copy of Notice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NoticeImplCopyWith<_$NoticeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
