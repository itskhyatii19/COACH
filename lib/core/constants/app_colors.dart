// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'package:flutter/material.dart';

/// Centralized color system for PosePilot AI.
///
/// Uses Material 3 color roles. All colors are defined as constants
/// for tree-shaking and compile-time optimization.
///
/// Light theme colors are accessed directly (e.g., [AppColors.primary]).
/// Dark theme colors use the `dark` prefix (e.g., [AppColors.darkPrimary]).
abstract final class AppColors {
  // ──────────────────────────────────────────────
  // Light Theme - Primary
  // ──────────────────────────────────────────────

  /// Primary brand color — Indigo 500.
  static const primary = Color(0xFF6366F1);

  /// Text/icon color on primary surfaces.
  static const onPrimary = Color(0xFFFFFFFF);

  /// Light container using primary hue.
  static const primaryContainer = Color(0xFFE0E7FF);

  /// Text/icon on primary container.
  static const onPrimaryContainer = Color(0xFF1E1B4B);

  // ──────────────────────────────────────────────
  // Light Theme - Secondary
  // ──────────────────────────────────────────────

  /// Secondary brand color — Teal 500.
  static const secondary = Color(0xFF14B8A6);

  /// Text/icon color on secondary surfaces.
  static const onSecondary = Color(0xFFFFFFFF);

  /// Light container using secondary hue.
  static const secondaryContainer = Color(0xFFCCFBF1);

  /// Text/icon on secondary container.
  static const onSecondaryContainer = Color(0xFF042F2E);

  // ──────────────────────────────────────────────
  // Light Theme - Tertiary
  // ──────────────────────────────────────────────

  /// Tertiary accent — Amber 500.
  static const tertiary = Color(0xFFF59E0B);

  /// Text/icon color on tertiary surfaces.
  static const onTertiary = Color(0xFFFFFFFF);

  /// Light container using tertiary hue.
  static const tertiaryContainer = Color(0xFFFEF3C7);

  /// Text/icon on tertiary container.
  static const onTertiaryContainer = Color(0xFF78350F);

  // ──────────────────────────────────────────────
  // Light Theme - Error
  // ──────────────────────────────────────────────

  /// Error color — Red 500.
  static const error = Color(0xFFEF4444);

  /// Text/icon color on error surfaces.
  static const onError = Color(0xFFFFFFFF);

  /// Light container using error hue.
  static const errorContainer = Color(0xFFFEE2E2);

  /// Text/icon on error container.
  static const onErrorContainer = Color(0xFF7F1D1D);

  // ──────────────────────────────────────────────
  // Light Theme - Surface & Background
  // ──────────────────────────────────────────────

  /// Default surface color for cards, sheets, and dialogs.
  static const surface = Color(0xFFFAFAFC);

  /// Text/icon color on surface.
  static const onSurface = Color(0xFF1E1B4B);

  /// Muted text/icon color on surface for secondary content.
  static const onSurfaceVariant = Color(0xFF49454F);

  /// Lowest-emphasis surface container (pure white).
  static const surfaceContainerLowest = Color(0xFFFFFFFF);

  /// Low-emphasis surface container.
  static const surfaceContainerLow = Color(0xFFF5F3FF);

  /// Default surface container.
  static const surfaceContainer = Color(0xFFEEEBFF);

  /// High-emphasis surface container.
  static const surfaceContainerHigh = Color(0xFFE8E5F0);

  /// Highest-emphasis surface container.
  static const surfaceContainerHighest = Color(0xFFE2DFE9);

  /// Inverse surface for contrast elements like snackbars.
  static const inverseSurface = Color(0xFF313033);

  /// Text/icon on inverse surface.
  static const onInverseSurface = Color(0xFFF4EFF4);

  // ──────────────────────────────────────────────
  // Light Theme - Outline
  // ──────────────────────────────────────────────

  /// Primary outline / border color.
  static const outline = Color(0xFFC4B5FD);

  /// Subtle outline for dividers and decorative borders.
  static const outlineVariant = Color(0xFFE9E5F5);

  // ──────────────────────────────────────────────
  // Light Theme - Misc
  // ──────────────────────────────────────────────

  /// Shadow color for elevation effects.
  static const shadow = Color(0xFF000000);

  /// Scrim color for modal overlays.
  static const scrim = Color(0xFF000000);

  // ══════════════════════════════════════════════
  // DARK THEME
  // ══════════════════════════════════════════════

  /// Dark theme primary — Indigo 400.
  static const darkPrimary = Color(0xFF818CF8);

  /// Text/icon on dark primary.
  static const darkOnPrimary = Color(0xFF1E1B4B);

  /// Dark primary container — Indigo 800.
  static const darkPrimaryContainer = Color(0xFF312E81);

  /// Text/icon on dark primary container.
  static const darkOnPrimaryContainer = Color(0xFFE0E7FF);

  /// Dark secondary — Teal 400.
  static const darkSecondary = Color(0xFF2DD4BF);

  /// Text/icon on dark secondary.
  static const darkOnSecondary = Color(0xFF042F2E);

  /// Dark secondary container — Teal 800.
  static const darkSecondaryContainer = Color(0xFF115E59);

  /// Text/icon on dark secondary container.
  static const darkOnSecondaryContainer = Color(0xFFCCFBF1);

  /// Dark tertiary — Amber 400.
  static const darkTertiary = Color(0xFFFBBF24);

  /// Text/icon on dark tertiary.
  static const darkOnTertiary = Color(0xFF78350F);

  /// Dark tertiary container — Amber 800.
  static const darkTertiaryContainer = Color(0xFF92400E);

  /// Text/icon on dark tertiary container.
  static const darkOnTertiaryContainer = Color(0xFFFEF3C7);

  /// Dark error — Red 300.
  static const darkError = Color(0xFFFCA5A5);

  /// Text/icon on dark error.
  static const darkOnError = Color(0xFF7F1D1D);

  /// Dark error container — Red 800.
  static const darkErrorContainer = Color(0xFF991B1B);

  /// Text/icon on dark error container.
  static const darkOnErrorContainer = Color(0xFFFEE2E2);

  /// Dark surface background.
  static const darkSurface = Color(0xFF1E1E2E);

  /// Text/icon on dark surface.
  static const darkOnSurface = Color(0xFFE0E7FF);

  /// Muted text/icon on dark surface.
  static const darkOnSurfaceVariant = Color(0xFFCAC4D0);

  /// Lowest-emphasis dark surface container.
  static const darkSurfaceContainerLowest = Color(0xFF121218);

  /// Low-emphasis dark surface container.
  static const darkSurfaceContainerLow = Color(0xFF1A1A28);

  /// Default dark surface container.
  static const darkSurfaceContainer = Color(0xFF252538);

  /// High-emphasis dark surface container.
  static const darkSurfaceContainerHigh = Color(0xFF2E2E42);

  /// Highest-emphasis dark surface container.
  static const darkSurfaceContainerHighest = Color(0xFF38384C);

  /// Dark inverse surface for contrast elements.
  static const darkInverseSurface = Color(0xFFE6E1E5);

  /// Text/icon on dark inverse surface.
  static const darkOnInverseSurface = Color(0xFF313033);

  /// Dark outline / border color.
  static const darkOutline = Color(0xFF4C4478);

  /// Dark subtle outline for dividers.
  static const darkOutlineVariant = Color(0xFF3B3560);

  // ══════════════════════════════════════════════
  // SEMANTIC COLORS — Coaching UI
  // ══════════════════════════════════════════════

  /// Score ≥ 90 — Excellent pose alignment.
  static const scoreExcellent = Color(0xFF10B981);

  /// Score 70–89 — Good pose with minor adjustments.
  static const scoreGood = Color(0xFF3B82F6);

  /// Score 50–69 — Fair pose, needs improvement.
  static const scoreFair = Color(0xFFF59E0B);

  /// Score < 50 — Poor pose, major corrections needed.
  static const scorePoor = Color(0xFFEF4444);

  /// Skeleton overlay color rendered on the camera preview.
  static const skeletonOverlay = Color(0xFF6366F1);

  /// Landmark dot color for detected body keypoints.
  static const landmarkDot = Color(0xFF14B8A6);

  /// Auto-capture countdown accent color.
  static const captureCountdown = Color(0xFFF59E0B);

  /// Capture flash overlay color.
  static const captureFlash = Color(0xFFFFFFFF);

  // ══════════════════════════════════════════════
  // GRADIENTS
  // ══════════════════════════════════════════════

  /// Primary gradient for premium call-to-action buttons.
  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
  );

  /// Score gradient used in progress indicators and score arcs.
  static const scoreGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [scoreExcellent, scoreGood, scoreFair, scorePoor],
    stops: [0.0, 0.33, 0.66, 1.0],
  );

  /// Dark premium gradient for immersive backgrounds.
  static const darkPremiumGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1E1E2E), Color(0xFF121218)],
  );

  /// Onboarding gradient blending primary and secondary hues.
  static const onboardingGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6366F1), Color(0xFF14B8A6)],
  );

  /// Returns the appropriate semantic score color for [score].
  ///
  /// - ≥ 90 → [scoreExcellent] (green)
  /// - ≥ 70 → [scoreGood] (blue)
  /// - ≥ 50 → [scoreFair] (amber)
  /// - < 50 → [scorePoor] (red)
  static Color scoreColor(double score) {
    if (score >= 90) return scoreExcellent;
    if (score >= 70) return scoreGood;
    if (score >= 50) return scoreFair;
    return scorePoor;
  }
}
