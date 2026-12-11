import 'package:intl/intl.dart';

/// Formats notice `published_at` strings (e.g. `09:45:00` or ISO-8601) for UI display.
class DateFormatter {
  const DateFormatter._();

  static String formatPublishedTime(String rawTime, {String? locale}) {
    final trimmed = rawTime.trim();
    if (trimmed.isEmpty) return '';

    final isoParsed = DateTime.tryParse(trimmed);
    if (isoParsed != null) {
      return DateFormat.jm(locale).format(isoParsed);
    }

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
        final now = DateTime.now();
        final dt = DateTime(now.year, now.month, now.day, hour, minute, second);
        return DateFormat.jm(locale).format(dt);
      }
    }

    return trimmed;
  }
}
