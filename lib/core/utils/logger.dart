// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Centralized structured logging for PosePilot AI.
///
/// Provides leveled logging with automatic tag formatting.
/// In debug mode, logs are sent to `dart:developer` log.
/// In release mode, only warnings and errors are logged.
///
/// Usage:
/// ```dart
/// AppLogger.info('Pose detected', tag: 'PoseEngine');
/// AppLogger.warning('Low confidence', tag: 'FusionLayer', data: {'score': 0.2});
/// AppLogger.error('Model failed to load', tag: 'TFLite', error: e, stackTrace: st);
/// ```
abstract final class AppLogger {
  static const String _appName = 'PosePilot';

  /// Log level thresholds.
  /// In release mode, only [Level.warning] and above are logged.
  static const int _debugLevel = 0;
  static const int _infoLevel = 500;
  static const int _warningLevel = 900;
  static const int _errorLevel = 1000;
  static const int _fatalLevel = 1200;

  /// Logs a debug message. Only visible in debug mode.
  static void debug(
    String message, {
    String? tag,
    Map<String, dynamic>? data,
  }) {
    if (kDebugMode) {
      _log(message, level: _debugLevel, tag: tag, data: data);
    }
  }

  /// Logs an informational message.
  static void info(
    String message, {
    String? tag,
    Map<String, dynamic>? data,
  }) {
    if (kDebugMode) {
      _log(message, level: _infoLevel, tag: tag, data: data);
    }
  }

  /// Logs a warning message.
  static void warning(
    String message, {
    String? tag,
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(
      message,
      level: _warningLevel,
      tag: tag,
      data: data,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Logs an error message.
  static void error(
    String message, {
    String? tag,
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(
      message,
      level: _errorLevel,
      tag: tag,
      data: data,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Logs a fatal error message.
  static void fatal(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(
      message,
      level: _fatalLevel,
      tag: tag,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void _log(
    String message, {
    required int level,
    String? tag,
    Map<String, dynamic>? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final buffer = StringBuffer()..write(message);

    if (data != null && data.isNotEmpty) {
      buffer
        ..write(' | ')
        ..write(data.entries.map((e) => '${e.key}=${e.value}').join(', '));
    }

    if (error != null) {
      buffer
        ..write(' | error=')
        ..write(error);
    }

    developer.log(
      buffer.toString(),
      name: tag != null ? '$_appName.$tag' : _appName,
      level: level,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
