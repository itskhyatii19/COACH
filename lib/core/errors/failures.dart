// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

/// Represents a failure in the application domain layer.
///
/// Uses Dart 3 sealed classes for exhaustive pattern matching.
/// Each failure type carries a human-readable [message] and an
/// optional [stackTrace] for debugging.
///
/// Failures are returned from repositories — they are never thrown.
/// Use with `Result` or `Either` types for functional error handling.
///
/// Usage:
/// ```dart
/// final result = await repository.getData();
/// switch (result) {
///   case Success(:final data): handleData(data);
///   case Error(:final failure):
///     switch (failure) {
///       case ServerFailure(:final message): showError(message);
///       case NetworkFailure(): showOfflineMessage();
///       case CacheFailure(): clearCache();
///     }
/// }
/// ```
sealed class Failure {
  /// Creates a [Failure] with a required [message] and optional
  /// [stackTrace].
  const Failure({required this.message, this.stackTrace});

  /// Human-readable error message suitable for display to the user.
  final String message;

  /// Optional stack trace captured at the point of failure.
  final StackTrace? stackTrace;

  @override
  String toString() => '$runtimeType: $message';
}

/// Server returned an error response (4xx or 5xx status code).
///
/// Includes an optional [statusCode] for programmatic handling
/// of specific HTTP error codes.
final class ServerFailure extends Failure {
  /// Creates a [ServerFailure] with the server's error [message]
  /// and optional [statusCode].
  const ServerFailure({
    required super.message,
    super.stackTrace,
    this.statusCode,
  });

  /// The HTTP status code returned by the server, if available.
  final int? statusCode;
}

/// No internet connection or DNS resolution failed.
///
/// Provides a default user-friendly message that can be overridden.
final class NetworkFailure extends Failure {
  /// Creates a [NetworkFailure] with a default offline message.
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
    super.stackTrace,
  });
}

/// Local cache read or write operation failed.
///
/// Typically occurs when SharedPreferences, Hive, or local database
/// operations encounter errors.
final class CacheFailure extends Failure {
  /// Creates a [CacheFailure] with a default storage error message.
  const CacheFailure({
    super.message = 'Failed to access local storage.',
    super.stackTrace,
  });
}

/// Firebase or other authentication provider returned an error.
///
/// Includes an optional [code] for mapping to specific auth error
/// types (e.g., `user-not-found`, `wrong-password`).
final class AuthFailure extends Failure {
  /// Creates an [AuthFailure] with the auth provider's error
  /// [message] and optional error [code].
  const AuthFailure({
    required super.message,
    super.stackTrace,
    this.code,
  });

  /// The authentication error code from the provider.
  final String? code;
}

/// File system or cloud storage operation failed.
///
/// Used when saving, reading, or deleting files encounters errors.
final class StorageFailure extends Failure {
  /// Creates a [StorageFailure] with a descriptive [message].
  const StorageFailure({
    required super.message,
    super.stackTrace,
  });
}

/// Camera, sensor, or other device hardware access failed.
///
/// Used when the camera fails to initialize, sensors are unavailable,
/// or device-specific operations encounter errors.
final class DeviceFailure extends Failure {
  /// Creates a [DeviceFailure] with a descriptive [message].
  const DeviceFailure({
    required super.message,
    super.stackTrace,
  });
}

/// AI model loading, initialization, or inference failed.
///
/// Includes an optional [engineId] to identify which AI engine
/// encountered the error (e.g., `movenet`, `expression_classifier`).
final class AIFailure extends Failure {
  /// Creates an [AIFailure] with a descriptive [message] and
  /// optional [engineId].
  const AIFailure({
    required super.message,
    super.stackTrace,
    this.engineId,
  });

  /// The identifier of the AI engine that failed.
  final String? engineId;
}

/// A required system permission was denied by the user.
///
/// Includes an optional [permission] string to identify which
/// permission was denied (e.g., `camera`, `photos`, `microphone`).
final class PermissionFailure extends Failure {
  /// Creates a [PermissionFailure] with a descriptive [message]
  /// and optional [permission] identifier.
  const PermissionFailure({
    required super.message,
    super.stackTrace,
    this.permission,
  });

  /// The name of the permission that was denied.
  final String? permission;
}

/// A feature requires a premium subscription that the user
/// does not have.
///
/// Provides a default message encouraging subscription upgrade.
final class SubscriptionFailure extends Failure {
  /// Creates a [SubscriptionFailure] with a default paywall message.
  const SubscriptionFailure({
    super.message = 'This feature requires a premium subscription.',
    super.stackTrace,
  });
}

/// An unexpected or unhandled error occurred.
///
/// This is the catch-all failure type for errors that do not fit
/// into any other category. Should be rare in production.
final class UnexpectedFailure extends Failure {
  /// Creates an [UnexpectedFailure] with a default retry message.
  const UnexpectedFailure({
    super.message = 'An unexpected error occurred. Please try again.',
    super.stackTrace,
  });
}
