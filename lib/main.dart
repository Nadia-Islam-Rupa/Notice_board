import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/core/constants/asset_constants.dart';
import 'package:notice_board/core/localization/localization_config.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: LocalizationConfig.supportedLocales,
      path: AssetConstants.translationsPath,
      fallbackLocale: LocalizationConfig.fallbackLocale,
      child: ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const NoticeApp(),
      ),
    ),
  );
}
