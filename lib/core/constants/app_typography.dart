// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized typography system for PosePilot AI.
///
/// Built on Google Fonts Inter for a clean, modern aesthetic.
/// Follows Material 3 type scale with additional coaching-specific
/// styles for the real-time pose coaching UI.
///
/// Usage:
/// ```dart
/// Text('Hello', style: AppTypography.textTheme.headlineLarge);
/// Text('87', style: AppTypography.scoreDisplay);
/// ```
abstract final class AppTypography {
  /// Base [TextTheme] using the Inter font family.
  ///
  /// Provides all Material 3 type scale roles from [displayLarge]
  /// through [labelSmall]. Apply via [ThemeData.textTheme].
  static TextTheme get textTheme => TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          height: 1.12,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.16,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.22,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.25,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.29,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.33,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          height: 1.27,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          height: 1.50,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          height: 1.50,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          height: 1.43,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          height: 1.33,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 1.43,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.33,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 1.45,
        ),
      );

  // ────────────────────────────────────────────
  // Custom Coaching Styles
  // ────────────────────────────────────────────

  /// Large score display for the coaching screen (e.g., "87").
  ///
  /// Uses bold weight and tight letter-spacing for maximum
  /// readability in the camera overlay.
  static TextStyle get scoreDisplay => GoogleFonts.inter(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.5,
        height: 1.0,
      );

  /// Coaching instruction text shown below the camera preview.
  ///
  /// Used for real-time feedback like "Raise your chin slightly".
  static TextStyle get instructionText => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
        height: 1.44,
      );

  /// Coaching banner headline displayed above the score.
  ///
  /// Used for contextual headings like "Posture Check" or
  /// "Great Progress!".
  static TextStyle get coachingBanner => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.40,
      );

  /// Small all-caps label for score categories (e.g., "POSE SCORE").
  ///
  /// Uses wide letter-spacing for visual distinction.
  static TextStyle get scoreLabel => GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
        height: 1.60,
      );
}
