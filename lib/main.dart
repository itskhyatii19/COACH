// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:posepilot_ai/app.dart';
import 'package:posepilot_ai/core/utils/logger.dart';

/// Application entry point.
///
/// Performs the following initialization sequence:
/// 1. Flutter engine binding
/// 2. System UI configuration
/// 3. Hive local storage initialization
/// 4. Firebase initialization (when configured)
/// 5. Global error handling setup
/// 6. App launch within [ProviderScope]
void main() {
  final future = runZonedGuarded(
    () async {
      // Ensure Flutter bindings are initialized.
      WidgetsFlutterBinding.ensureInitialized();

      // Configure system UI.
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      // Initialize Hive for local storage.
      await Hive.initFlutter();

      // Firebase initialization will be added when Firebase project
      // is configured with google-services.json / GoogleService-Info.plist.
      // await Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // );

      AppLogger.info('Application initialized successfully', tag: 'Main');

      // Set up global Flutter error handling.
      FlutterError.onError = (details) {
        AppLogger.error(
          'Flutter framework error',
          tag: 'FlutterError',
          error: details.exception,
          stackTrace: details.stack,
        );
      };

      // Launch the app within Riverpod's ProviderScope.
      runApp(
        const ProviderScope(
          child: PosePilotApp(),
        ),
      );
    },
    // Catch any uncaught errors in the zone.
    (error, stackTrace) {
      AppLogger.fatal(
        'Uncaught zone error',
        tag: 'Main',
        error: error,
        stackTrace: stackTrace,
      );
    },
  );
  if (future != null) {
    unawaited(future);
  }
}
