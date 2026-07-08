// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// A widget wrapper that enforces a minimum touch target of 48×48 dp.
///
/// Material 3 guidelines and WCAG 2.1 SC 2.5.5 require interactive elements
/// to have a minimum touch target of at least 48×48 device-independent pixels.
/// This widget wraps any [child] and ensures the tappable area is never smaller
/// than [minSize] (defaults to 48.0) in both width and height.
///
/// The [child] is centered within the enforced area. If the child is already
/// larger than [minSize], no additional sizing is applied.
///
/// Usage:
/// ```dart
/// TouchTarget(
///   child: IconButton(
///     icon: const Icon(Icons.close),
///     onPressed: () => Navigator.pop(context),
///   ),
/// )
/// ```
///
/// See also:
///
///  * [AccessibilityUtils], which provides static accessibility helpers.
class TouchTarget extends StatelessWidget {
  /// Creates a touch target enforcer that wraps [child].
  ///
  /// The [minSize] defaults to 48.0 dp as recommended by Material 3 and
  /// WCAG 2.1 SC 2.5.5.
  const TouchTarget({
    required this.child,
    super.key,
    this.minSize = 48.0,
    this.semanticLabel,
  }) : assert(minSize > 0, 'minSize must be positive');

  /// The widget to wrap with an enforced minimum touch area.
  final Widget child;

  /// The minimum width and height in logical pixels for the touch target.
  ///
  /// Defaults to 48.0 dp per Material 3 accessibility guidelines.
  final double minSize;

  /// An optional semantic label applied to the touch target region.
  ///
  /// When provided, a [Semantics] widget with this label wraps the child
  /// to improve screen reader experience.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    Widget result = ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: minSize,
        minHeight: minSize,
      ),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: child,
      ),
    );

    if (semanticLabel != null) {
      result = Semantics(
        label: semanticLabel,
        child: result,
      );
    }

    return result;
  }
}

/// Standalone accessibility utilities for PosePilot AI.
///
/// This class provides a collection of static helper methods for building
/// accessible Flutter UIs. It covers:
///
/// - **Semantic label construction** for scores, coaching instructions, and
///   buttons so that screen readers convey meaningful context.
/// - **Dynamic text scaling** detection and clamping to prevent layout
///   overflow while respecting user preferences.
/// - **WCAG AA contrast compliance** checking between foreground and
///   background colors using the relative luminance formula.
/// - **Reduced motion detection** via `MediaQuery.disableAnimations`.
/// - **Screen reader announcements** via `SemanticsService.sendAnnouncement`.
///
/// All methods are static and the class cannot be instantiated or extended.
///
/// Usage:
/// ```dart
/// // Check if user prefers reduced motion
/// if (AccessibilityUtils.isReducedMotionEnabled(context)) {
///   // Skip animation
/// }
///
/// // Build a semantic label for a score
/// final label = AccessibilityUtils.scoreSemanticLabel(
///   scoreName: 'Form Accuracy',
///   scoreValue: 85,
///   maxValue: 100,
/// );
/// ```
abstract final class AccessibilityUtils {
  // ---------------------------------------------------------------------------
  // Semantic Label Helpers
  // ---------------------------------------------------------------------------

  /// Builds a descriptive semantic label for a numeric score value.
  ///
  /// Screen readers will announce something like:
  /// *"Form Accuracy: 85 out of 100"*
  ///
  /// Parameters:
  /// - [scoreName]: The human-readable name of the metric (e.g., "Form Accuracy").
  /// - [scoreValue]: The current numeric value of the score.
  /// - [maxValue]: The maximum possible value. Defaults to 100.
  /// - [unit]: An optional unit suffix (e.g., "percent", "points").
  ///
  /// Returns a localized-friendly `String` suitable for `Semantics.label`.
  static String scoreSemanticLabel({
    required String scoreName,
    required num scoreValue,
    num maxValue = 100,
    String? unit,
  }) {
    final buffer = StringBuffer('$scoreName: $scoreValue out of $maxValue');
    if (unit != null && unit.isNotEmpty) {
      buffer.write(' $unit');
    }
    return buffer.toString();
  }

  /// Builds a semantic label for a coaching instruction.
  ///
  /// Produces a label such as:
  /// *"Coaching instruction: Keep your back straight. Step 3 of 5."*
  ///
  /// Parameters:
  /// - [instruction]: The textual coaching instruction.
  /// - [stepNumber]: The current step number within a sequence, if applicable.
  /// - [totalSteps]: The total number of steps, if applicable.
  ///
  /// Returns a `String` suitable for `Semantics.label`.
  static String coachingInstructionSemanticLabel({
    required String instruction,
    int? stepNumber,
    int? totalSteps,
  }) {
    final buffer = StringBuffer('Coaching instruction: $instruction');
    if (stepNumber != null && totalSteps != null) {
      buffer.write('. Step $stepNumber of $totalSteps');
    } else if (stepNumber != null) {
      buffer.write('. Step $stepNumber');
    }
    return buffer.toString();
  }

  /// Builds a semantic label for an interactive button.
  ///
  /// Produces a label such as:
  /// *"Start Coaching session, button, double tap to activate"*
  ///
  /// Parameters:
  /// - [label]: The visible button label text.
  /// - [hint]: An optional action hint (e.g., "double tap to activate").
  ///   Defaults to `'double tap to activate'`.
  /// - [isEnabled]: Whether the button is currently enabled. When `false`,
  ///   the label appends ", disabled".
  ///
  /// Returns a `String` suitable for `Semantics.label`.
  static String buttonSemanticLabel({
    required String label,
    String hint = 'double tap to activate',
    bool isEnabled = true,
  }) {
    final buffer = StringBuffer('$label, button');
    if (!isEnabled) {
      buffer.write(', disabled');
    } else if (hint.isNotEmpty) {
      buffer.write(', $hint');
    }
    return buffer.toString();
  }

  // ---------------------------------------------------------------------------
  // Dynamic Text Scale
  // ---------------------------------------------------------------------------

  /// Returns `true` when the user has enabled large/accessible text scaling.
  ///
  /// This checks whether the [MediaQuery.textScalerOf] result produces a
  /// scaled value greater than the [threshold] (default 1.3) for a base
  /// font size of 14.0 sp. A threshold of 1.3 captures the "Large" and
  /// above text size settings on most platforms.
  ///
  /// Usage:
  /// ```dart
  /// if (AccessibilityUtils.isLargeTextEnabled(context)) {
  ///   // Use a more compact layout to avoid overflow
  /// }
  /// ```
  static bool isLargeTextEnabled(
    BuildContext context, {
    double threshold = 1.3,
  }) {
    final textScaler = MediaQuery.textScalerOf(context);
    final scaledSize = textScaler.scale(14);
    return (scaledSize / 14.0) > threshold;
  }

  /// Clamps the effective [TextScaler] so the scale factor stays within
  /// \[[minScale], [maxScale]\].
  ///
  /// This prevents excessively large or small text that can break layouts
  /// while still respecting the user's accessibility preferences within
  /// a reasonable range.
  ///
  /// Parameters:
  /// - [context]: The current build context to read [MediaQuery] from.
  /// - [minScale]: The minimum allowed scale factor. Defaults to 0.8.
  /// - [maxScale]: The maximum allowed scale factor. Defaults to 2.0.
  ///
  /// Returns a clamped [TextScaler] that can be applied to a [MediaQuery]
  /// override or directly to [Text.textScaler].
  ///
  /// Usage:
  /// ```dart
  /// final clamped = AccessibilityUtils.clampedTextScaler(context);
  /// Text('Hello', textScaler: clamped);
  /// ```
  static TextScaler clampedTextScaler(
    BuildContext context, {
    double minScale = 0.8,
    double maxScale = 2.0,
  }) {
    assert(minScale > 0, 'minScale must be positive');
    assert(maxScale >= minScale, 'maxScale must be >= minScale');

    final textScaler = MediaQuery.textScalerOf(context);
    return textScaler.clamp(minScaleFactor: minScale, maxScaleFactor: maxScale);
  }

  // ---------------------------------------------------------------------------
  // Contrast Compliance
  // ---------------------------------------------------------------------------

  /// Checks whether two colors meet the WCAG AA contrast ratio requirement.
  ///
  /// WCAG 2.1 Success Criterion 1.4.3 requires a contrast ratio of at least
  /// **4.5:1** for normal text and **3.0:1** for large text (18sp+ or 14sp+
  /// bold). This method defaults to the stricter 4.5:1 ratio.
  ///
  /// The contrast ratio is calculated using the relative luminance formula
  /// defined in [WCAG 2.1](https://www.w3.org/TR/WCAG21/#dfn-contrast-ratio):
  ///
  /// ```dart
  /// ratio = (L1 + 0.05) / (L2 + 0.05)
  /// ```
  ///
  /// where `L1` is the lighter luminance and `L2` is the darker luminance.
  ///
  /// Parameters:
  /// - [foreground]: The foreground (text) color.
  /// - [background]: The background color.
  /// - [requiredRatio]: The minimum contrast ratio. Defaults to 4.5 (AA normal text).
  ///
  /// Returns `true` if the contrast ratio meets or exceeds [requiredRatio].
  ///
  /// Usage:
  /// ```dart
  /// final passes = AccessibilityUtils.meetsContrastRatio(
  ///   foreground: Colors.white,
  ///   background: Colors.blue,
  /// );
  /// ```
  static bool meetsContrastRatio({
    required Color foreground,
    required Color background,
    double requiredRatio = 4.5,
  }) {
    final ratio = contrastRatio(foreground, background);
    return ratio >= requiredRatio;
  }

  /// Computes the WCAG 2.1 contrast ratio between two colors.
  ///
  /// Returns a value between 1.0 (identical colors) and 21.0 (black vs white).
  ///
  /// Parameters:
  /// - [colorA]: The first color.
  /// - [colorB]: The second color.
  ///
  /// See [meetsContrastRatio] for compliance checking.
  static double contrastRatio(Color colorA, Color colorB) {
    final luminanceA = colorA.computeLuminance();
    final luminanceB = colorB.computeLuminance();

    final lighter =
        luminanceA > luminanceB ? luminanceA : luminanceB;
    final darker =
        luminanceA > luminanceB ? luminanceB : luminanceA;

    return (lighter + 0.05) / (darker + 0.05);
  }

  // ---------------------------------------------------------------------------
  // Reduced Motion
  // ---------------------------------------------------------------------------

  /// Returns `true` when the user has requested reduced motion.
  ///
  /// This reads [MediaQueryData.disableAnimations] from the nearest
  /// [MediaQuery] ancestor. When `true`, animations and transitions should
  /// be minimised or removed entirely to respect the user's system-level
  /// "reduce motion" / "remove animations" preference.
  ///
  /// Usage:
  /// ```dart
  /// final duration = AccessibilityUtils.isReducedMotionEnabled(context)
  ///     ? Duration.zero
  ///     : const Duration(milliseconds: 300);
  /// ```
  static bool isReducedMotionEnabled(BuildContext context) {
    return MediaQuery.disableAnimationsOf(context);
  }

  /// Returns an appropriate [Duration] based on the user's reduced motion
  /// preference.
  ///
  /// When reduced motion is enabled, returns [Duration.zero]. Otherwise,
  /// returns the provided [duration].
  ///
  /// Parameters:
  /// - [context]: The current build context.
  /// - [duration]: The desired animation duration when motion is allowed.
  ///
  /// Usage:
  /// ```dart
  /// final animDuration = AccessibilityUtils.effectiveDuration(
  ///   context,
  ///   duration: const Duration(milliseconds: 300),
  /// );
  /// ```
  static Duration effectiveDuration(
    BuildContext context, {
    required Duration duration,
  }) {
    return isReducedMotionEnabled(context) ? Duration.zero : duration;
  }

  // ---------------------------------------------------------------------------
  // Screen Reader Helpers
  // ---------------------------------------------------------------------------

  /// Announces a message to the platform's screen reader.
  ///
  /// This wraps `SemanticsService.sendAnnouncement` to send an accessibility
  /// announcement that will be read aloud by TalkBack (Android),
  /// VoiceOver (iOS/macOS), or Narrator (Windows).
  ///
  /// Parameters:
  /// - [message]: The text to announce.
  /// - [textDirection]: The text direction for the announcement.
  ///   Defaults to [TextDirection.ltr].
  /// - [assertiveness]: The assertiveness level of the announcement.
  ///   Defaults to [Assertiveness.polite], which waits for the current
  ///   speech to finish before announcing. Use [Assertiveness.assertive]
  ///   for urgent, interrupting announcements.
  ///
  /// Usage:
  /// ```dart
  /// await AccessibilityUtils.announceForAccessibility(
  ///   'Pose analysis complete. Your score is 92 out of 100.',
  /// );
  /// ```
  static Future<void> announceForAccessibility(
    String message, {
    TextDirection textDirection = TextDirection.ltr,
    Assertiveness assertiveness = Assertiveness.polite,
  }) async {
    final view = PlatformDispatcher.instance.implicitView;
    if (view == null) return;
    await SemanticsService.sendAnnouncement(
      view,
      message,
      textDirection,
      assertiveness: assertiveness,
    );
  }

  /// Announces a live region update to the screen reader.
  ///
  /// This is a convenience method for urgent announcements that interrupt
  /// the current screen reader output. Internally it calls
  /// [announceForAccessibility] with [Assertiveness.assertive].
  ///
  /// Suitable for real-time coaching feedback where the user must be
  /// notified immediately (e.g., "Warning: Poor posture detected").
  ///
  /// Parameters:
  /// - [message]: The urgent message to announce.
  /// - [textDirection]: The text direction. Defaults to [TextDirection.ltr].
  ///
  /// Usage:
  /// ```dart
  /// await AccessibilityUtils.announceUrgent(
  ///   'Warning: Incorrect form detected. Straighten your back.',
  /// );
  /// ```
  static Future<void> announceUrgent(
    String message, {
    TextDirection textDirection = TextDirection.ltr,
  }) {
    return announceForAccessibility(
      message,
      textDirection: textDirection,
      assertiveness: Assertiveness.assertive,
    );
  }
}
