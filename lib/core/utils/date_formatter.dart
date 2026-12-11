import 'package:intl/intl.dart';

/// Parses and formats notice `published_at` timestamps relative to `server_time`.
class DateFormatter {
  const DateFormatter._();

  static String formatPublishedTime(DateTime publishedAt, {String? locale}) {
    return formatRelative(publishedAt, locale: locale);
  }

  /// Parses either an ISO-8601 string or an `HH:mm:ss` time-of-day string
  /// anchored to [referenceTime] (or `DateTime.now()`).
  static DateTime? parsePublishedAt(String rawTime, {DateTime? referenceTime}) {
    final trimmed = rawTime.trim();
    if (trimmed.isEmpty) return null;

    final isoParsed = DateTime.tryParse(trimmed);
    if (isoParsed != null) return isoParsed;

    final parts = trimmed.split(':');
    if (parts.length >= 2) {
      final hour = int.tryParse(parts[0]);
      final minute = int.tryParse(parts[1]);
      final second = parts.length >= 3 ? (int.tryParse(parts[2]) ?? 0) : 0;
      if (hour != null &&
          minute != null &&
          hour >= 0 &&
          hour < 24 &&
          minute >= 0 &&
          minute < 60) {
        final ref = (referenceTime ?? DateTime.now()).toLocal();
        return DateTime(ref.year, ref.month, ref.day, hour, minute, second);
      }
    }
    return null;
  }

  /// Formats [publishedAt] as a relative/friendly label (`2 h ago`, `Yesterday`,
  /// `Mon`, or `9:45 AM`) relative to [referenceTime].
  static String formatRelative(
    DateTime? publishedAt, {
    DateTime? referenceTime,
    String? locale,
    String fallback = '',
  }) {
    if (publishedAt == null) return fallback;

    final ref = (referenceTime ?? DateTime.now()).toLocal();
    final localDt = publishedAt.toLocal();
    final diff = ref.difference(localDt);
    final isBangla = locale != null && locale.startsWith('bn');
    final numFmt = NumberFormat.decimalPattern(locale);

    if (diff.inSeconds < 0) {
      return DateFormat.jm(locale).format(localDt);
    }
    if (diff.inMinutes < 1) {
      return isBangla ? 'এইমাত্র' : 'Just now';
    }
    if (diff.inMinutes < 60) {
      final m = numFmt.format(diff.inMinutes);
      return isBangla ? '$m মি. আগে' : '$m m ago';
    }
    if (diff.inHours < 24 && localDt.day == ref.day) {
      final h = numFmt.format(diff.inHours);
      return isBangla ? '$h ঘ. আগে' : '$h h ago';
    }

    final refDay = DateTime(ref.year, ref.month, ref.day);
    final targetDay = DateTime(localDt.year, localDt.month, localDt.day);
    final dayDiff = refDay.difference(targetDay).inDays;

    if (dayDiff == 1) {
      return isBangla ? 'গতকাল' : 'Yesterday';
    }
    if (dayDiff > 1 && dayDiff < 7) {
      return DateFormat.E(locale).format(localDt);
    }
    return DateFormat.MMMd(locale).format(localDt);
  }
}
