// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:connectivity_plus/connectivity_plus.dart';

/// Provides network connectivity status.
///
/// Uses [Connectivity] plugin to check current connection type.
/// The [isConnected] getter checks for WiFi, mobile, or ethernet.
abstract interface class NetworkInfo {
  /// Whether the device currently has an active internet connection.
  Future<bool> get isConnected;

  /// Stream of connectivity changes.
  Stream<List<ConnectivityResult>> get onConnectivityChanged;
}

/// Implementation of [NetworkInfo] using [Connectivity] plugin.
final class NetworkInfoImpl implements NetworkInfo {
  /// Creates a [NetworkInfoImpl] with the given [Connectivity] instance.
  const NetworkInfoImpl({required this.connectivity});

  /// The [Connectivity] plugin instance used to check network status.
  final Connectivity connectivity;

  @override
  Future<bool> get isConnected async {
    final results = await connectivity.checkConnectivity();
    return results.any(
      (result) =>
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet,
    );
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      connectivity.onConnectivityChanged;
}
