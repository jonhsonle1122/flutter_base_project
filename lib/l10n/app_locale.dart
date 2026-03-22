import 'dart:ui';

import 'package:flutter/material.dart';

enum AppLanguage {
  system,
  english,
  vietnamese,
}

extension AppLanguageX on AppLanguage {
  Locale? get locale {
    switch (this) {
      case AppLanguage.system:
        return null;
      case AppLanguage.english:
        return const Locale('en');
      case AppLanguage.vietnamese:
        return const Locale('vi');
    }
  }
}

abstract final class AppLocale {
  static const supportedLocales = [
    Locale('en'),
    Locale('vi'),
  ];

  static Locale resolve(Locale? locale, Iterable<Locale> supportedLocales) {
    if (locale == null) {
      return AppLocale.supportedLocales.first;
    }

    for (final supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return supportedLocale;
      }
    }

    return AppLocale.supportedLocales.first;
  }

  static Locale currentPlatformLocale() {
    return PlatformDispatcher.instance.locale;
  }
}
