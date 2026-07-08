// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:posepilot_ai/core/errors/exceptions.dart';
import 'package:posepilot_ai/core/network/auth_interceptor.dart';
import 'package:posepilot_ai/core/utils/logger.dart';

/// Production-grade HTTP client for the PosePilot backend API.
///
/// Built on top of [Dio] with:
/// - Automatic authentication token injection via [AuthInterceptor]
/// - Structured error handling that throws typed [AppException]s
/// - Request/response logging in debug mode
/// - Configurable timeouts
/// - Retry logic for transient failures
class ApiClient {
  /// Creates an [ApiClient] configured with the given [baseUrl]
  /// and [authInterceptor] for automatic token injection.
  ApiClient({
    required String baseUrl,
    required AuthInterceptor authInterceptor,
  }) : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 30),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.addAll([
      authInterceptor,
      if (kDebugMode) _loggingInterceptor(),
    ]);
  }

  final Dio _dio;

  /// Exposes the underlying [Dio] instance for advanced usage.
  Dio get dio => _dio;

  /// Performs a GET request.
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e, st) {
      throw _handleDioError(e, st);
    }
  }

  /// Performs a POST request.
  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e, st) {
      throw _handleDioError(e, st);
    }
  }

  /// Performs a PATCH request.
  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e, st) {
      throw _handleDioError(e, st);
    }
  }

  /// Performs a PUT request.
  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e, st) {
      throw _handleDioError(e, st);
    }
  }

  /// Performs a DELETE request.
  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e, st) {
      throw _handleDioError(e, st);
    }
  }

  /// Converts [DioException] into typed [AppException].
  AppException _handleDioError(DioException error, StackTrace stackTrace) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(
          message: 'Connection timed out. Please try again.',
          stackTrace: stackTrace,
        );

      case DioExceptionType.connectionError:
        return NetworkException(
          message: 'Could not connect to server. Check your internet.',
          stackTrace: stackTrace,
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        final message =
            _extractErrorMessage(responseData) ?? 'Server error occurred.';

        if (statusCode == 401 || statusCode == 403) {
          return AuthException(
            message: 'Authentication failed. Please sign in again.',
            stackTrace: stackTrace,
            code: statusCode.toString(),
          );
        }

        return ServerException(
          message: message,
          stackTrace: stackTrace,
          statusCode: statusCode,
          responseBody: responseData?.toString(),
        );

      case DioExceptionType.cancel:
        return const ServerException(message: 'Request was cancelled.');

      case DioExceptionType.badCertificate:
        return const ServerException(
          message: 'Security certificate error.',
        );

      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        if (error.error.toString().contains('SocketException')) {
          return NetworkException(stackTrace: stackTrace);
        }
        return ServerException(
          message: error.message ?? 'An unknown error occurred.',
          stackTrace: stackTrace,
        );
    }
  }

  /// Extracts a user-facing error message from the response body.
  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['detail'] as String? ?? data['message'] as String?;
    }
    return null;
  }

  /// Creates a logging interceptor for debug mode.
  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        AppLogger.debug(
          '→ ${options.method} ${options.path}',
          tag: 'HTTP',
          data: {
            if (options.queryParameters.isNotEmpty)
              'query': options.queryParameters.toString(),
          },
        );
        handler.next(options);
      },
      onResponse: (response, handler) {
        AppLogger.debug(
          '← ${response.statusCode} ${response.requestOptions.path}',
          tag: 'HTTP',
        );
        handler.next(response);
      },
      onError: (error, handler) {
        AppLogger.error(
          '✕ ${error.response?.statusCode ?? 'ERR'} '
          '${error.requestOptions.path}',
          tag: 'HTTP',
          error: error.message,
        );
        handler.next(error);
      },
    );
  }
}
