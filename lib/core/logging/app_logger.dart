import 'dart:developer' as developer;

class AppLogger {
  AppLogger._();

  static final AppLogger instance = AppLogger._();

  void info(String message) {
    developer.log(message, name: 'APP');
  }

  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: 'APP',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}

