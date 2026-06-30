// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:posepilot_ai/core/router/app_router.dart';
import 'package:posepilot_ai/core/theme/app_theme.dart';

/// Root widget of the PosePilot AI application.
///
/// Configures:
/// - Material 3 theming (light and dark)
/// - GoRouter navigation
/// - Global error handling
/// - Responsive behavior
class PosePilotApp extends ConsumerWidget {
  /// Creates the root application widget.
  const PosePilotApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      // ── App Identity ──
      title: 'PosePilot AI',
      debugShowCheckedModeBanner: false,

      // ── Theming ──
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,

      // ── Navigation ──
      routerConfig: router,

      // ── Builder for global overlays ──
      builder: (context, child) {
        // Apply global text scaling limits for accessibility
        // while maintaining layout integrity.
        final mediaQueryData = MediaQuery.of(context).copyWith(
          textScaler: MediaQuery.of(context).textScaler.clamp(
            minScaleFactor: 0.8,
            maxScaleFactor: 1.4,
          ),
        );

        return MediaQuery(
          data: mediaQueryData,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
