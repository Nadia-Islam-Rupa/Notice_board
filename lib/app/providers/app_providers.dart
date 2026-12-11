import 'package:flutter/material.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_providers.g.dart';

/// Manages and persists light/dark/system [ThemeMode].
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    return ref.read(localStorageProvider).getThemeMode();
  }

  Future<void> toggle(Brightness currentBrightness) async {
    final next = currentBrightness == Brightness.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    state = next;
    await ref.read(localStorageProvider).saveThemeMode(next);
  }
}
