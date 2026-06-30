// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:posepilot_ai/core/env/env.dart';
import 'package:posepilot_ai/core/network/api_client.dart';
import 'package:posepilot_ai/core/network/auth_interceptor.dart';
import 'package:posepilot_ai/core/network/network_info.dart';

part 'providers.g.dart';

/// Provides the [NetworkInfo] instance for connectivity checks.
@Riverpod(keepAlive: true)
NetworkInfo networkInfo(NetworkInfoRef ref) {
  return NetworkInfoImpl(connectivity: Connectivity());
}

/// Provides the [AuthInterceptor] for injecting auth tokens.
///
/// The token provider currently returns null (no auth implemented yet).
/// This will be connected to Firebase Auth in milestone 5.
@Riverpod(keepAlive: true)
AuthInterceptor authInterceptor(AuthInterceptorRef ref) {
  return AuthInterceptor(
    tokenProvider: () async {
      // Will be replaced with:
      // final user = FirebaseAuth.instance.currentUser;
      // return user?.getIdToken();
      return null;
    },
  );
}

/// Provides the [ApiClient] for making HTTP requests to the backend.
@Riverpod(keepAlive: true)
ApiClient apiClient(ApiClientRef ref) {
  final interceptor = ref.watch(authInterceptorProvider);
  return ApiClient(
    baseUrl: Env.apiBaseUrl,
    authInterceptor: interceptor,
  );
}

/// Stream of connectivity changes for offline-awareness.
@riverpod
Stream<List<ConnectivityResult>> connectivityStream(
  ConnectivityStreamRef ref,
) {
  return Connectivity().onConnectivityChanged;
}
