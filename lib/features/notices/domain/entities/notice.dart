import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Categories supported by Notice 101.
enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromString(String value) {
    return switch (value.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}

/// Filter tabs for the main notice list.
enum NoticeFilter { all, unread }

/// Core domain entity representing a single notice.
@freezed
class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  String localizedTitle(String languageCode) {
    return languageCode == 'bn' ? titleBn : titleEn;
  }

  String localizedBody(String languageCode) {
    return languageCode == 'bn' ? bodyBn : bodyEn;
  }
}

/// Result returned by fetching notices, including server reference time.
typedef NoticeFeed = ({DateTime serverTime, List<Notice> notices});
