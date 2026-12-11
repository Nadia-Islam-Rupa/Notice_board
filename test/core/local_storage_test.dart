import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/storage/local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('LocalStorage', () {
    test('returns empty map when no read states are stored', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorage(prefs);

      expect(storage.getReadStates(), isEmpty);
    });

    test('saves and restores single and multiple read states', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorage(prefs);

      await storage.saveReadState('n_001', true);
      await storage.saveReadState('n_002', false);

      expect(storage.getReadStates(), {'n_001': true, 'n_002': false});

      await storage.clearReadStates();
      expect(storage.getReadStates(), isEmpty);
    });

    test('handles corrupted JSON safely without throwing', () async {
      SharedPreferences.setMockInitialValues({
        AppConstants.readStateStorageKey: '{not valid json',
      });
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorage(prefs);

      expect(storage.getReadStates(), isEmpty);
    });

    test('saves and restores theme mode', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = LocalStorage(prefs);

      expect(storage.getThemeMode(), ThemeMode.system);

      await storage.saveThemeMode(ThemeMode.dark);
      expect(storage.getThemeMode(), ThemeMode.dark);
    });
  });
}
