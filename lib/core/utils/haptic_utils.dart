// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/services.dart';

/// Haptic feedback utilities for tactile user feedback.
///
/// Provides semantic haptic methods for different interactions.
/// All methods are no-ops on platforms that don't support haptics.
abstract final class HapticUtils {
  /// Light haptic for UI interactions (button taps, toggles).
  static Future<void> light() async {
    await HapticFeedback.lightImpact();
  }

  /// Medium haptic for significant actions (photo capture).
  static Future<void> medium() async {
    await HapticFeedback.mediumImpact();
  }

  /// Heavy haptic for major events (auto-capture trigger).
  static Future<void> heavy() async {
    await HapticFeedback.heavyImpact();
  }

  /// Selection haptic for picker/scroll interactions.
  static Future<void> selection() async {
    await HapticFeedback.selectionClick();
  }

  /// Success haptic pattern (double light tap).
  static Future<void> success() async {
    await HapticFeedback.mediumImpact();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await HapticFeedback.lightImpact();
  }

  /// Error haptic pattern (heavy single tap).
  static Future<void> error() async {
    await HapticFeedback.heavyImpact();
  }

  /// Score milestone haptic (triggered when passing a score threshold).
  static Future<void> scoreMilestone() async {
    await HapticFeedback.mediumImpact();
    await Future<void>.delayed(const Duration(milliseconds: 80));
    await HapticFeedback.mediumImpact();
    await Future<void>.delayed(const Duration(milliseconds: 80));
    await HapticFeedback.heavyImpact();
  }
}
