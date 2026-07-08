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

  // ────────────────────────────────────────────
  // Shadow System
  // ────────────────────────────────────────────

  /// Subtle shadow for cards at rest.
  static const List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  /// Medium shadow for elevated cards and dropdowns.
  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  /// Large shadow for floating elements, FABs, modals.
  static const List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  /// Extra-large shadow for dialogs and popovers.
  static const List<BoxShadow> shadowXLarge = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  // ────────────────────────────────────────────
  // Avatar Sizes
  // ────────────────────────────────────────────

  /// Extra-small avatar — 24px, for inline mentions.
  static const double avatarXSmall = 24;

  /// Small avatar — 32px, for list items.
  static const double avatarSmall = 32;

  /// Medium avatar — 40px, for cards and comments.
  static const double avatarMedium = 40;

  /// Large avatar — 56px, for profile headers.
  static const double avatarLarge = 56;

  /// Extra-large avatar — 80px, for profile pages.
  static const double avatarXLarge = 80;

  /// Hero avatar — 120px, for onboarding and profile edit.
  static const double avatarHero = 120;

  // ────────────────────────────────────────────
  // Minimum Touch Targets (Accessibility)
  // ────────────────────────────────────────────

  /// Minimum interactive touch target — 48px (WCAG 2.5.5).
  static const double touchTargetMin = 48;

  /// Comfortable touch target — 56px.
  static const double touchTargetComfortable = 56;

  // ────────────────────────────────────────────
  // Animation Curves
  // ────────────────────────────────────────────

  /// Standard curve for most transitions.
  static const Curve curveStandard = Curves.easeInOutCubic;

  /// Deceleration curve for entering elements.
  static const Curve curveDecelerate = Curves.easeOut;

  /// Acceleration curve for exiting elements.
  static const Curve curveAccelerate = Curves.easeIn;

  /// Emphasized curve for hero transitions.
  static const Curve curveEmphasized = Curves.easeInOutCubicEmphasized;

  /// Bounce curve for playful micro-interactions.
  static const Curve curveBounce = Curves.elasticOut;

  /// Spring curve for natural-feeling animations.
  static const Curve curveSpring = Curves.easeOutBack;

  // ────────────────────────────────────────────
  // Screen Padding (Additional Presets)
  // ────────────────────────────────────────────

  /// Compact screen padding — 12px per side.
  static const screenPaddingCompact =
      EdgeInsets.symmetric(horizontal: spacing12);

  /// Vertical section padding — 24px top/bottom.
  static const sectionPadding = EdgeInsets.symmetric(vertical: spacing24);

  /// Card content padding — 16px all sides.
  static const cardPadding = EdgeInsets.all(spacing16);

  /// Card content padding compact — 12px all sides.
  static const cardPaddingCompact = EdgeInsets.all(spacing12);
}
