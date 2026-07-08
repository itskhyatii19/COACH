// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

/// Base exception for all PosePilot application exceptions.
///
/// Unlike `Failure` (which represents domain-level errors returned
/// by repositories), exceptions are thrown at the data layer and
/// caught by repositories which convert them to `Failure` instances.
///
/// Uses Dart 3 sealed classes for exhaustive pattern matching in
/// repository catch blocks.
///
/// Usage:
/// ```dart
/// try {
///   final response = await dio.get(url);
///   return parseResponse(response);
/// } on DioException catch (e) {
///   throw ServerException(
///     message: e.message ?? 'Unknown server error',
///     statusCode: e.response?.statusCode,
///   );
/// }
/// ```
sealed class AppException implements Exception {
  /// Creates an [AppException] with a required [message] and
  /// optional [stackTrace].
  const AppException({required this.message, this.stackTrace});

  /// Human-readable description of what went wrong.
  final String message;

  /// Optional stack trace captured at the point of the exception.
  final StackTrace? stackTrace;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when the server returns a non-2xx HTTP response.
///
/// Carries the [statusCode] and optional [responseBody] for
/// debugging and error categorization in the repository layer.
final class ServerException extends AppException {
  /// Creates a [ServerException] with the server's error details.
  const ServerException({
    required super.message,
    super.stackTrace,
    this.statusCode,
    this.responseBody,
  });

  /// The HTTP status code from the server response.
  final int? statusCode;

  /// The raw response body for debugging purposes.
  final String? responseBody;
}

/// Thrown when there is no internet connectivity or DNS resolution
/// fails.
///
/// Provides a default message suitable for display.
final class NetworkException extends AppException {
  /// Creates a [NetworkException] with a default connectivity message.
  const NetworkException({
    super.message = 'No internet connection.',
    super.stackTrace,
  });
}

/// Thrown when local cache operations (read, write, delete) fail.
///
/// Applies to SharedPreferences, Hive, SQLite, or any other local
/// storage mechanism.
final class CacheException extends AppException {
  /// Creates a [CacheException] with a default storage message.
  const CacheException({
    super.message = 'Cache operation failed.',
    super.stackTrace,
  });
}

/// Thrown when authentication operations fail.
///
/// Includes an optional [code] for mapping to specific
/// authentication error types from Firebase or other providers.
final class AuthException extends AppException {
  /// Creates an [AuthException] with the provider's error details.
  const AuthException({
    required super.message,
    super.stackTrace,
    this.code,
  });

  /// The authentication error code from the provider
  /// (e.g., `user-not-found`, `wrong-password`).
  final String? code;
}

/// Thrown when an AI engine encounters an error during model
/// loading, preprocessing, or inference.
///
/// Includes an optional [engineId] to identify which engine failed.
final class AIException extends AppException {
  /// Creates an [AIException] with the engine's error details.
  const AIException({
    required super.message,
    super.stackTrace,
    this.engineId,
  });

  /// The identifier of the AI engine that encountered the error
  /// (e.g., `movenet_lightning`, `expression_classifier`).
  final String? engineId;
}

/// Thrown when a required system permission is not granted.
///
/// Used by data sources that access camera, photos, microphone,
/// or location services.
final class PermissionException extends AppException {
  /// Creates a [PermissionException] with a descriptive [message].
  const PermissionException({
    required super.message,
    super.stackTrace,
  });
}
