import 'package:flutter/material.dart'; 
import 'package:flutter_localizations/flutter_localizations.dart'; 
import 'package:flutter_base/core/config/app_config.dart'; 
import 'package:flutter_base/core/theme/app_theme.dart'; 
import 'package:flutter_base/l10n/app_locale.dart'; 
import 'package:flutter_base/l10n/generated/app_localizations.dart'; 
import 'package:flutter_base/l10n/locale_provider.dart'; 
import 'package:flutter_base/router/app_router.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart'; 
 
class App extends ConsumerWidget { 
  const App({ 
    required this.config, 
    super.key, 
  }); 
 
  final AppConfig config; 
 
  @override 
  Widget build(BuildContext context, WidgetRef ref) { 
    final router = ref.watch(appRouterProvider); 
    final selectedLanguage = ref.watch(localeControllerProvider); 
 
    return MaterialApp.router( 
      onGenerateTitle: (context) => AppLocalizations.of(context)?.appTitle ?? config.appName, 
      debugShowCheckedModeBanner: false, 
      theme: AppTheme.light(), 
      routerConfig: router, 
      locale: selectedLanguage.locale, 
      supportedLocales: AppLocale.supportedLocales, 
      localeResolutionCallback: AppLocale.resolve, 
      localizationsDelegates: const [ 
        AppLocalizations.delegate, 
        GlobalMaterialLocalizations.delegate, 
        GlobalWidgetsLocalizations.delegate, 
        GlobalCupertinoLocalizations.delegate, 
      ], 
    ); 
  } 
}
