import 'package:flutter/material.dart';
import 'package:flutter_base/l10n/app_locale.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocaleController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => AppLanguage.system;

  void setLanguage(AppLanguage language) {
    state = language;
  }

  Locale? get locale => state.locale;
}

final localeControllerProvider =
    NotifierProvider<LocaleController, AppLanguage>(LocaleController.new);
