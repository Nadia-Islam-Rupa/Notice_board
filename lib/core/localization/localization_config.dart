import 'package:flutter/material.dart';

/// Supported locales and localization defaults for EasyLocalization.
class LocalizationConfig {
  const LocalizationConfig._();

  static const Locale english = Locale('en', 'US');
  static const Locale bangla = Locale('bn', 'BD');

  static const List<Locale> supportedLocales = [english, bangla];
  static const Locale fallbackLocale = english;
}
