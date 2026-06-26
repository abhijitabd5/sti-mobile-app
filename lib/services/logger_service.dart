import 'package:logger/logger.dart';
import 'package:flutter/foundation.dart';

class LoggerService {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
    level: kDebugMode ? Level.debug : Level.info,
  );

  // Debug logging
  static void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  // Info logging
  static void info(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  // Warning logging
  static void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  // Error logging
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  // Fatal error logging
  static void fatal(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }

  // Log API request
  static void logRequest(
    String method,
    String url, [
    Map<String, dynamic>? data,
  ]) {
    if (kDebugMode) {
      debug('API Request: $method $url', data);
    }
  }

  // Log API response
  static void logResponse(
    String method,
    String url,
    int statusCode, [
    dynamic data,
  ]) {
    if (kDebugMode) {
      debug('API Response: $method $url [$statusCode]', data);
    }
  }

  // Log user action
  static void logUserAction(String action, [Map<String, dynamic>? context]) {
    info('User Action: $action', context);
  }

  // Log navigation
  static void logNavigation(String from, String to) {
    if (kDebugMode) {
      debug('Navigation: $from -> $to');
    }
  }
}
