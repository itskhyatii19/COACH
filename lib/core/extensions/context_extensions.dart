// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// Extension on [BuildContext] for convenient access to theme,
/// media query, and navigation properties.
///
/// These extensions reduce boilerplate and improve readability
/// throughout the widget layer. Instead of writing
/// `Theme.of(context).colorScheme.primary`, use
/// `context.colorScheme.primary`.
///
/// Usage:
/// ```dart
/// @override
/// Widget build(BuildContext context) {
///   return Container(
///     color: context.colorScheme.primary,
///     child: Text(
///       'Hello',
///       style: context.textTheme.headlineLarge,
///     ),
///   );
/// }
/// ```
extension ContextExtensions on BuildContext {
  // ────────────────────────────────────────────
  // Theme
  // ────────────────────────────────────────────

  /// The current [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// The current [ColorScheme] from the active theme.
  ColorScheme get colorScheme => theme.colorScheme;

  /// The current [TextTheme] from the active theme.
  TextTheme get textTheme => theme.textTheme;

  /// Whether the current theme brightness is [Brightness.dark].
  bool get isDarkMode => theme.brightness == Brightness.dark;

  // ────────────────────────────────────────────
  // Media Query
  // ────────────────────────────────────────────

  /// The current screen size from [MediaQuery].
  Size get screenSize => MediaQuery.sizeOf(this);

  /// The current screen width in logical pixels.
  double get screenWidth => screenSize.width;

  /// The current screen height in logical pixels.
  double get screenHeight => screenSize.height;

  /// Top safe area padding (status bar height).
  double get topPadding => MediaQuery.paddingOf(this).top;

  /// Bottom safe area padding (navigation bar / home indicator).
  double get bottomPadding => MediaQuery.paddingOf(this).bottom;

  /// The current device pixel ratio.
  double get devicePixelRatio => MediaQuery.devicePixelRatioOf(this);

  // ────────────────────────────────────────────
  // Responsive
  // ────────────────────────────────────────────

  /// Whether the current screen width qualifies as mobile-sized
  /// (below [AppDimensions.breakpointMobile]).
  bool get isMobile => AppDimensions.isMobile(this);

  /// Whether the current screen width qualifies as tablet-sized
  /// (between [AppDimensions.breakpointMobile] and
  /// [AppDimensions.breakpointDesktop]).
  bool get isTablet => AppDimensions.isTablet(this);

  // ────────────────────────────────────────────
  // Navigation
  // ────────────────────────────────────────────

  /// Pops the current route off the navigator stack.
  ///
  /// Optionally returns a [result] to the previous route.
  void pop<T>([T? result]) => Navigator.of(this).pop(result);

  /// Whether the navigator can pop the current route.
  bool get canPop => Navigator.of(this).canPop();

  // ────────────────────────────────────────────
  // Overlay
  // ────────────────────────────────────────────

  /// Shows a [SnackBar] using the nearest [ScaffoldMessenger].
  ///
  /// Returns a controller for programmatic dismissal.
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar(
    SnackBar snackBar,
  ) {
    return ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }

  /// Hides the currently visible [SnackBar], if any.
  void hideSnackBar() {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
  }

  // ────────────────────────────────────────────
  // Focus
  // ────────────────────────────────────────────

  /// Unfocuses any currently focused input field.
  ///
  /// Useful for dismissing the keyboard on form submissions
  /// or tap-outside-to-dismiss patterns.
  void unfocus() => FocusScope.of(this).unfocus();
}
