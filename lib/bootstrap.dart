import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_base/app/app.dart';
import 'package:flutter_base/core/config/app_config.dart';
import 'package:flutter_base/core/logging/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> bootstrap({
  required AppConfig config,
}) async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    AppLogger.instance.error(
      'Flutter framework error',
      error: details.exception,
      stackTrace: details.stack,
    );
  };

  await runZonedGuarded(
    () async {
      runApp(
        ProviderScope(
          overrides: [
            appConfigProvider.overrideWithValue(config),
          ],
          child: App(config: config),
        ),
      );
    },
    (error, stackTrace) {
      AppLogger.instance.error(
        'Uncaught zone error',
        error: error,
        stackTrace: stackTrace,
      );
    },
  );
}

