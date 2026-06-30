// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'package:flutter/material.dart';

/// Centralized dimension constants for PosePilot AI.
///
/// Provides a consistent spacing system based on a 4px grid,
/// border radii, elevation levels, icon sizes, component sizes,
/// animation durations, and responsive breakpoints.
///
/// Usage:
/// ```dart
/// Padding(padding: EdgeInsets.all(AppDimensions.spacing16));
/// ClipRRect(borderRadius: AppDimensions.borderRadiusMedium);
/// ```
abstract final class AppDimensions {
  // ────────────────────────────────────────────
  // Spacing (based on 4px grid)
  // ────────────────────────────────────────────

  /// 2px spacing — hairline gaps.
  static const double spacing2 = 2;

  /// 4px spacing — minimal padding.
  static const double spacing4 = 4;

  /// 6px spacing — tight padding.
  static const double spacing6 = 6;

  /// 8px spacing — compact element spacing.
  static const double spacing8 = 8;

  /// 12px spacing — related element grouping.
  static const double spacing12 = 12;

  /// 16px spacing — standard content padding.
  static const double spacing16 = 16;

  /// 20px spacing — medium content separation.
  static const double spacing20 = 20;

  /// 24px spacing — section padding.
  static const double spacing24 = 24;

  /// 32px spacing — large section separation.
  static const double spacing32 = 32;

  /// 40px spacing — prominent visual gap.
  static const double spacing40 = 40;

  /// 48px spacing — major section divider.
  static const double spacing48 = 48;

  /// 56px spacing — extra-large gap.
  static const double spacing56 = 56;

  /// 64px spacing — hero section spacing.
  static const double spacing64 = 64;

  /// 80px spacing — maximum content spacing.
  static const double spacing80 = 80;

  // ────────────────────────────────────────────
  // Border Radius
  // ────────────────────────────────────────────

  /// Small radius — 8px, for chips and small cards.
  static const double radiusSmall = 8;

  /// Medium radius — 12px, for standard cards and containers.
  static const double radiusMedium = 12;

  /// Large radius — 16px, for prominent cards and sheets.
  static const double radiusLarge = 16;

  /// Extra-large radius — 24px, for bottom sheets and modals.
  static const double radiusXLarge = 24;

  /// Round radius — 100px, for fully rounded elements (pills).
  static const double radiusRound = 100;

  /// Small [BorderRadius] — 8px on all corners.
  static const borderRadiusSmall =
      BorderRadius.all(Radius.circular(radiusSmall));

  /// Medium [BorderRadius] — 12px on all corners.
  static const borderRadiusMedium =
      BorderRadius.all(Radius.circular(radiusMedium));

  /// Large [BorderRadius] — 16px on all corners.
  static const borderRadiusLarge =
      BorderRadius.all(Radius.circular(radiusLarge));

  /// Extra-large [BorderRadius] — 24px on all corners.
  static const borderRadiusXLarge =
      BorderRadius.all(Radius.circular(radiusXLarge));

  /// Fully rounded [BorderRadius] — 100px on all corners.
  static const borderRadiusRound =
      BorderRadius.all(Radius.circular(radiusRound));

  // ────────────────────────────────────────────
  // Elevation
  // ────────────────────────────────────────────

  /// No elevation — flat surface.
  static const double elevationNone = 0;

  /// Low elevation — subtle shadow for cards.
  static const double elevationLow = 1;

  /// Medium elevation — raised cards and buttons.
  static const double elevationMedium = 3;

  /// High elevation — floating action buttons and menus.
  static const double elevationHigh = 6;

  /// Highest elevation — modals and dialogs.
  static const double elevationHighest = 8;

  // ────────────────────────────────────────────
  // Icon Sizes
  // ────────────────────────────────────────────

  /// Small icon — 16px, for inline indicators.
  static const double iconSmall = 16;

  /// Medium icon — 24px, standard icon size.
  static const double iconMedium = 24;

  /// Large icon — 32px, for prominent actions.
  static const double iconLarge = 32;

  /// Extra-large icon — 48px, for hero icons and illustrations.
  static const double iconXLarge = 48;

  // ────────────────────────────────────────────
  // Component Sizes
  // ────────────────────────────────────────────

  /// Small button height — 36px.
  static const double buttonHeightSmall = 36;

  /// Medium button height — 48px.
  static const double buttonHeightMedium = 48;

  /// Large button height — 56px, for primary CTAs.
  static const double buttonHeightLarge = 56;

  /// Minimum card height — 80px.
  static const double cardMinHeight = 80;

  /// Bottom navigation bar height — 80px.
  static const double bottomNavHeight = 80;

  /// App bar height — 64px.
  static const double appBarHeight = 64;

  // ────────────────────────────────────────────
  // Screen Padding
  // ────────────────────────────────────────────

  /// Standard horizontal screen padding — 16px per side.
  static const screenPadding = EdgeInsets.symmetric(horizontal: spacing16);

  /// Large horizontal screen padding — 24px per side.
  static const screenPaddingLarge = EdgeInsets.symmetric(horizontal: spacing24);

  // ────────────────────────────────────────────
  // Animation Durations
  // ────────────────────────────────────────────

  /// Fast animation — 150ms, for micro-interactions.
  static const Duration animationFast = Duration(milliseconds: 150);

  /// Normal animation — 300ms, for standard transitions.
  static const Duration animationNormal = Duration(milliseconds: 300);

  /// Slow animation — 500ms, for page transitions.
  static const Duration animationSlow = Duration(milliseconds: 500);

  /// Very slow animation — 800ms, for hero/onboarding transitions.
  static const Duration animationVerySlow = Duration(milliseconds: 800);

  // ────────────────────────────────────────────
  // Breakpoints
  // ────────────────────────────────────────────

  /// Mobile breakpoint — screens narrower than 600px.
  static const double breakpointMobile = 600;

  /// Tablet breakpoint — screens 600px to 899px wide.
  static const double breakpointTablet = 900;

  /// Desktop breakpoint — screens 1200px and wider.
  static const double breakpointDesktop = 1200;

  /// Returns `true` if the screen width is below [breakpointMobile].
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < breakpointMobile;

  /// Returns `true` if the screen width is between
  /// [breakpointMobile] (inclusive) and [breakpointDesktop] (exclusive).
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= breakpointMobile && width < breakpointDesktop;
  }
}
