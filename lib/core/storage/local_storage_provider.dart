import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/core/storage/local_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'local_storage_provider.g.dart';

/// Must be overridden at app startup with the initialized [SharedPreferences] instance.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope.',
  );
}

/// Provides [LocalStorage] backed by [SharedPreferences].
@Riverpod(keepAlive: true)
LocalStorage localStorage(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorage(prefs);
}
