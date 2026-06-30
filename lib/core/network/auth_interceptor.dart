// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:dio/dio.dart';

import 'package:posepilot_ai/core/utils/logger.dart';

/// Dio interceptor that attaches Firebase Auth ID token to every request.
///
/// The token provider is injected as a function to decouple this
/// interceptor from Firebase Auth implementation details.
///
/// If no token is available (user not signed in), requests are
/// sent without the Authorization header — the server will reject
/// them with 401 if authentication is required.
class AuthInterceptor extends Interceptor {
  /// Creates an [AuthInterceptor] with the given [tokenProvider].
  AuthInterceptor({required this.tokenProvider});

  /// Async function that returns the current Firebase ID token.
  /// Returns `null` if the user is not authenticated.
  final Future<String?> Function() tokenProvider;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await tokenProvider();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      AppLogger.warning(
        'Failed to get auth token',
        tag: 'AuthInterceptor',
        error: e,
      );
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      AppLogger.warning(
        'Received 401 Unauthorized — token may be expired',
        tag: 'AuthInterceptor',
      );
      // Future: trigger token refresh or sign-out flow.
    }
    handler.next(err);
  }
}
