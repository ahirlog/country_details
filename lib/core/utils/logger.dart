import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// App-wide logger. Silent in release builds.
abstract final class AppLogger {
  static final Logger _logger = Logger(
    level: kReleaseMode ? Level.off : Level.debug,
    printer: PrettyPrinter(methodCount: 0, errorMethodCount: 6),
  );

  static void d(String message) => _logger.d(message);
  static void i(String message) => _logger.i(message);
  static void w(String message, [Object? error]) =>
      _logger.w(message, error: error);
  static void e(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.e(message, error: error, stackTrace: stackTrace);
}
