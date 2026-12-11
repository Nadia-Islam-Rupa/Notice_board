import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/core/storage/local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Must be overridden at app startup with the initialized [SharedPreferences] instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope.',
  );
});

/// Provides [LocalStorage] backed by [SharedPreferences].
final localStorageProvider = Provider<LocalStorage>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorage(prefs);
});
