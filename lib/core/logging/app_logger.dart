import 'package:flutter/foundation.dart';

/// Log levels for different types of messages
enum LogLevel { debug, info, warning, error }

/// Secure logging utility that prevents debug information in production
class AppLogger {

  /// Logs debug information (only in debug mode)
  static void debug(String message, [String? tag]) {
    if (kDebugMode) {
      _log(LogLevel.debug, message, tag);
    }
  }

  /// Logs informational messages (only in debug mode)
  static void info(String message, [String? tag]) {
    if (kDebugMode) {
      _log(LogLevel.info, message, tag);
    }
  }

  /// Logs warning messages (only in debug mode)
  static void warning(String message, [String? tag]) {
    if (kDebugMode) {
      _log(LogLevel.warning, message, tag);
    }
  }

  /// Logs error messages (only in debug mode)
  /// In production, errors should be handled gracefully without logging
  static void error(String message, [String? tag, Object? error]) {
    if (kDebugMode) {
      _log(LogLevel.error, message, tag);
      if (error != null) {
        _log(LogLevel.error, 'Error details: $error', tag);
      }
    }
  }

  /// Internal logging method
  static void _log(LogLevel level, String message, String? tag) {
    if (!kDebugMode) return; // Double-check for production safety

    final timestamp = DateTime.now().toIso8601String();
    final levelStr = level.name.toUpperCase().padRight(7);
    final tagStr = tag != null ? '[$tag] ' : '';
    
    debugPrint('$timestamp $levelStr $tagStr$message');
  }

  /// Logs sensitive information (never logged, even in debug)
  static void sensitive(String message, [String? tag]) {
    // Never log sensitive information
    if (kDebugMode) {
      _log(LogLevel.info, '[SENSITIVE DATA REDACTED]', tag);
    }
  }

  /// Logs network requests/responses (only in debug mode)
  static void network(String message, [String? tag]) {
    if (kDebugMode) {
      _log(LogLevel.debug, message, tag ?? 'NETWORK');
    }
  }

  /// Logs authentication events (only in debug mode)
  static void auth(String message, [String? tag]) {
    if (kDebugMode) {
      _log(LogLevel.info, message, tag ?? 'AUTH');
    }
  }

  /// Logs user interactions (only in debug mode)  
  static void userAction(String action, [Map<String, dynamic>? context]) {
    if (kDebugMode) {
      final contextStr = context?.isNotEmpty ?? false 
          ? ' Context: $context' 
          : '';
      _log(LogLevel.info, 'User Action: $action$contextStr', 'UI');
    }
  }

  /// Logs performance metrics (only in debug mode)
  static void performance(String operation, Duration duration) {
    if (kDebugMode) {
      _log(
        LogLevel.info, 
        'Performance: $operation took ${duration.inMilliseconds}ms',
        'PERF',
      );
    }
  }
}
