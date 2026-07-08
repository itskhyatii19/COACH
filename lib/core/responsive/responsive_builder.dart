// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'package:flutter/material.dart';

// ════════════════════════════════════════════════════════════════════
// Screen Type
// ════════════════════════════════════════════════════════════════════

/// Describes the broad category of the current screen size.
///
/// Breakpoints used throughout the responsive system:
/// - [phone]: width < 600 logical pixels
/// - [tablet]: 600 ≤ width < 1200 logical pixels
/// - [desktop]: width ≥ 1200 logical pixels
enum ScreenType {
  /// A phone-sized screen (< 600px wide).
  phone,

  /// A tablet-sized screen (600–1199px wide).
  tablet,

  /// A desktop-sized screen (≥ 1200px wide).
  desktop,
}

// ════════════════════════════════════════════════════════════════════
// Breakpoint Constants (private)
// ════════════════════════════════════════════════════════════════════

/// Phone / tablet boundary.
const double _kPhoneBreakpoint = 600;

/// Tablet / desktop boundary.
const double _kDesktopBreakpoint = 1200;

/// Lower bound of the foldable detection range.
const double _kFoldableMinWidth = 600;

/// Upper bound of the foldable detection range.
const double _kFoldableMaxWidth = 900;

/// Maximum deviation from a 1:1 aspect ratio to still be
/// considered "close to square" (used for foldable detection).
const double _kFoldableAspectRatioTolerance = 0.2;

// ════════════════════════════════════════════════════════════════════
// Adaptive Padding Constants (private)
// ════════════════════════════════════════════════════════════════════

/// Horizontal padding on phone screens.
const double _kPhonePadding = 16;

/// Horizontal padding on tablet screens.
const double _kTabletPadding = 24;

/// Horizontal padding on desktop screens.
const double _kDesktopPadding = 32;

// ════════════════════════════════════════════════════════════════════
// Device Orientation Helper
// ════════════════════════════════════════════════════════════════════

/// Lightweight orientation helper that queries the current window
/// metrics without depending on Flutter's `DeviceOrientation` from
/// the `services` library.
///
/// Uses [MediaQuery.sizeOf] for rebuild-efficient lookups.
///
/// ```dart
/// if (PPDeviceOrientation.isLandscape(context)) {
///   // show side-by-side layout
/// }
/// ```
abstract final class PPDeviceOrientation {
  /// Returns `true` when the screen is wider than it is tall.
  static bool isLandscape(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.width > size.height;
  }

  /// Returns `true` when the screen is taller than it is wide,
  /// or exactly square.
  static bool isPortrait(BuildContext context) {
    return !isLandscape(context);
  }
}

// ════════════════════════════════════════════════════════════════════
// Responsive Builder
// ════════════════════════════════════════════════════════════════════

/// A builder callback used by [ResponsiveBuilder] to construct its
/// child for a particular [ScreenType].
typedef ResponsiveWidgetBuilder = Widget Function(
  BuildContext context,
  ScreenType screenType,
);

/// Renders one of three layouts depending on the current screen width.
///
/// [phone] is required. If [tablet] or [desktop] is omitted, the
/// next-smaller builder is used as a fallback:
///
/// | Screen width | Builder chosen              |
/// |--------------|-----------------------------|
/// | < 600        | [phone]                     |
/// | 600 – 1199   | [tablet] ?? [phone]         |
/// | ≥ 1200       | [desktop] ?? [tablet] ?? [phone] |
///
/// The widget uses [MediaQuery.sizeOf] so it only triggers rebuilds
/// when the screen *size* changes — not on every [MediaQueryData]
/// mutation.
///
/// ```dart
/// ResponsiveBuilder(
///   phone: (context, _) => const MobileHomeScreen(),
///   tablet: (context, _) => const TabletHomeScreen(),
///   desktop: (context, _) => const DesktopHomeScreen(),
/// )
/// ```
class ResponsiveBuilder extends StatelessWidget {
  /// Creates a [ResponsiveBuilder].
  ///
  /// The [phone] builder is required; [tablet] and [desktop] are
  /// optional and fall back to the next-smaller builder.
  const ResponsiveBuilder({
    required this.phone,
    this.tablet,
    this.desktop,
    super.key,
  });

  /// Builder for phone-sized screens (< 600px).
  final ResponsiveWidgetBuilder phone;

  /// Builder for tablet-sized screens (600–1199px).
  ///
  /// Falls back to [phone] when `null`.
  final ResponsiveWidgetBuilder? tablet;

  /// Builder for desktop-sized screens (≥ 1200px).
  ///
  /// Falls back to [tablet], then [phone], when `null`.
  final ResponsiveWidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    final screenType = ResponsiveUtils.screenType(context);

    switch (screenType) {
      case ScreenType.desktop:
        return (desktop ?? tablet ?? phone).call(context, screenType);
      case ScreenType.tablet:
        return (tablet ?? phone).call(context, screenType);
      case ScreenType.phone:
        return phone(context, screenType);
    }
  }
}

// ════════════════════════════════════════════════════════════════════
// Responsive Value
// ════════════════════════════════════════════════════════════════════

/// Resolves a value of type [T] based on the current [ScreenType].
///
/// [phone] is required. [tablet] and [desktop] fall back in the same
/// order as [ResponsiveBuilder]:
///
/// ```dart
/// final padding = ResponsiveValue<double>(
///   phone: 16,
///   tablet: 24,
///   desktop: 32,
/// ).resolve(context);
/// ```
class ResponsiveValue<T> {
  /// Creates a [ResponsiveValue].
  ///
  /// [phone] is the base value used on phone screens and as
  /// a fallback for larger screens when no override is provided.
  const ResponsiveValue({
    required this.phone,
    this.tablet,
    this.desktop,
  });

  /// Value used on phone-sized screens (< 600px).
  final T phone;

  /// Value used on tablet-sized screens (600–1199px).
  ///
  /// Falls back to [phone] when `null`.
  final T? tablet;

  /// Value used on desktop-sized screens (≥ 1200px).
  ///
  /// Falls back to [tablet], then [phone], when `null`.
  final T? desktop;

  /// Resolves and returns the appropriate value for the current
  /// screen size obtained from [context].
  T resolve(BuildContext context) {
    final screenType = ResponsiveUtils.screenType(context);

    switch (screenType) {
      case ScreenType.desktop:
        return desktop ?? tablet ?? phone;
      case ScreenType.tablet:
        return tablet ?? phone;
      case ScreenType.phone:
        return phone;
    }
  }
}

// ════════════════════════════════════════════════════════════════════
// Adaptive Padding
// ════════════════════════════════════════════════════════════════════

/// Wraps [child] with horizontal padding that scales with the current
/// screen size.
///
/// | Screen type | Horizontal padding |
/// |-------------|--------------------|
/// | Phone       | 16px               |
/// | Tablet      | 24px               |
/// | Desktop     | 32px               |
///
/// ```dart
/// AdaptivePadding(
///   child: Text('Hello'),
/// )
/// ```
class AdaptivePadding extends StatelessWidget {
  /// Creates an [AdaptivePadding] widget.
  const AdaptivePadding({
    required this.child,
    super.key,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveUtils.adaptivePadding(context),
      child: child,
    );
  }
}

// ════════════════════════════════════════════════════════════════════
// Safe Area Padding
// ════════════════════════════════════════════════════════════════════

/// Combines [SafeArea] with responsive horizontal padding.
///
/// Useful for top-level screen bodies that need both system-inset
/// protection and content padding that scales with screen size.
///
/// ```dart
/// SafeAreaPadding(
///   child: Column(children: [...]),
/// )
/// ```
class SafeAreaPadding extends StatelessWidget {
  /// Creates a [SafeAreaPadding] widget.
  const SafeAreaPadding({
    required this.child,
    super.key,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: ResponsiveUtils.adaptivePadding(context),
        child: child,
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════
// Responsive Utilities
// ════════════════════════════════════════════════════════════════════

/// Static helpers for querying screen metrics and deriving
/// layout decisions.
///
/// All methods use [MediaQuery.sizeOf] for efficient, size-only
/// subscriptions.
///
/// ```dart
/// final width = ResponsiveUtils.screenWidth(context);
/// final type  = ResponsiveUtils.screenType(context);
/// ```
abstract final class ResponsiveUtils {
  // ──────────────────────────────────────────────
  // Dimensions
  // ──────────────────────────────────────────────

  /// Returns the logical screen width in pixels.
  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  /// Returns the logical screen height in pixels.
  static double screenHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  // ──────────────────────────────────────────────
  // Screen Classification
  // ──────────────────────────────────────────────

  /// Determines the [ScreenType] for the current window size.
  ///
  /// - width < 600 → [ScreenType.phone]
  /// - 600 ≤ width < 1200 → [ScreenType.tablet]
  /// - width ≥ 1200 → [ScreenType.desktop]
  static ScreenType screenType(BuildContext context) {
    final width = screenWidth(context);

    if (width >= _kDesktopBreakpoint) return ScreenType.desktop;
    if (width >= _kPhoneBreakpoint) return ScreenType.tablet;
    return ScreenType.phone;
  }

  // ──────────────────────────────────────────────
  // Orientation
  // ──────────────────────────────────────────────

  /// Returns `true` when the screen is wider than it is tall.
  static bool isLandscape(BuildContext context) {
    return PPDeviceOrientation.isLandscape(context);
  }

  // ──────────────────────────────────────────────
  // Foldable Detection
  // ──────────────────────────────────────────────

  /// Heuristic check for foldable devices.
  ///
  /// Returns `true` when the width is between 600–900 logical pixels
  /// **and** the aspect ratio is close to 1:1 (within ±0.2).
  ///
  /// This is an approximation — true foldable detection would
  /// require platform-specific APIs.
  static bool isFoldable(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final aspectRatio = size.width / size.height;

    return width >= _kFoldableMinWidth &&
        width <= _kFoldableMaxWidth &&
        (aspectRatio - 1.0).abs() <= _kFoldableAspectRatioTolerance;
  }

  // ──────────────────────────────────────────────
  // Adaptive Padding
  // ──────────────────────────────────────────────

  /// Returns symmetric horizontal padding scaled to the current
  /// screen type.
  ///
  /// | Screen type | Horizontal padding |
  /// |-------------|--------------------|
  /// | Phone       | 16px               |
  /// | Tablet      | 24px               |
  /// | Desktop     | 32px               |
  static EdgeInsets adaptivePadding(BuildContext context) {
    final type = screenType(context);

    switch (type) {
      case ScreenType.desktop:
        return const EdgeInsets.symmetric(horizontal: _kDesktopPadding);
      case ScreenType.tablet:
        return const EdgeInsets.symmetric(horizontal: _kTabletPadding);
      case ScreenType.phone:
        return const EdgeInsets.symmetric(horizontal: _kPhonePadding);
    }
  }
}
