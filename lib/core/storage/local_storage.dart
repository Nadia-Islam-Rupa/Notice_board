import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read/unread states and user preferences locally.
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  /// Returns saved notice read overrides (`noticeId -> isRead`).
  /// Safely falls back to an empty map if stored data is missing or corrupted.
  Map<String, bool> getReadStates() {
    final raw = _prefs.getString(AppConstants.readStateStorageKey);
    if (raw == null || raw.isEmpty) {
      return const {};
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) {
        return const {};
      }
      final result = <String, bool>{};
      for (final entry in decoded.entries) {
        if (entry.key is String && entry.value is bool) {
          result[entry.key as String] = entry.value as bool;
        }
      }
      return result;
    } catch (e, st) {
      debugPrint('Failed to decode saved notice read states: $e\n$st');
      return const {};
    }
  }

  /// Persists the read state for a single notice without overwriting others.
  Future<void> saveReadState(String noticeId, bool isRead) async {
    final current = Map<String, bool>.from(getReadStates());
    current[noticeId] = isRead;
    await saveAllReadStates(current);
  }

  /// Persists the full map of read states.
  Future<void> saveAllReadStates(Map<String, bool> states) async {
    await _prefs.setString(
      AppConstants.readStateStorageKey,
      jsonEncode(states),
    );
  }

  /// Clears all persisted notice read states.
  Future<void> clearReadStates() async {
    await _prefs.remove(AppConstants.readStateStorageKey);
  }

  /// Reads the persisted [ThemeMode], defaulting to [ThemeMode.system].
  ThemeMode getThemeMode() {
    final value = _prefs.getString(AppConstants.themeModeStorageKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  /// Persists the selected [ThemeMode].
  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(AppConstants.themeModeStorageKey, mode.name);
  }
}
