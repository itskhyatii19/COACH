// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:envied/envied.dart';

part 'env.g.dart';

/// Compile-time environment configuration.
///
/// Values are read from the `.env` file at build time via `envied`.
/// This ensures type safety and compile-time validation of
/// environment variables.
///
/// Setup:
/// 1. Copy `.env.example` to `.env`
/// 2. Fill in the required values
/// 3. Run `dart run build_runner build`
@Envied(path: '.env', obfuscate: true)
abstract class Env {
  /// The base URL for the PosePilot backend API.
  @EnviedField(varName: 'API_BASE_URL')
  static final String apiBaseUrl = _Env.apiBaseUrl;

  /// Current environment name (development, staging, production).
  @EnviedField(varName: 'ENVIRONMENT', defaultValue: 'development')
  static final String environment = _Env.environment;

  /// Whether the current environment is production.
  static bool get isProduction => environment == 'production';

  /// Whether the current environment is development.
  static bool get isDevelopment => environment == 'development';
}
