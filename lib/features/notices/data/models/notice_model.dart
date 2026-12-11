// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/core/utils/date_formatter.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

/// Data-transfer model matching the mock API JSON payload.
@freezed
class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  Notice toDomain({bool? isReadOverride, DateTime? referenceTime}) {
    final parsed = DateFormatter.parsePublishedAt(
      publishedAt,
      referenceTime: referenceTime,
    );
    return Notice(
      id: id,
      category: NoticeCategory.fromString(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: parsed ?? referenceTime ?? DateTime.now(),
      isRead: isReadOverride ?? isRead,
      attachmentUrl: attachmentUrl,
    );
  }
}
