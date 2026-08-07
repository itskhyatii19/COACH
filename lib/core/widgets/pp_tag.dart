// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The size of a [PPTag].
enum PPTagSize {
  /// Small tag — compact padding, labelSmall typography.
  small,

  /// Medium tag — standard padding, bodySmall typography.
  medium,

  /// Large tag — generous padding, bodyMedium typography.
  large,
}

/// The color variant of a [PPTag].
enum PPTagVariant {
  /// Primary brand color.
  primary,

  /// Secondary brand color.
  secondary,

  /// Success / excellent state.
  success,

  /// Warning / attention state.
  warning,

  /// Error / danger state.
  error,

  /// Neutral / default.
  neutral,

  /// Informational.
  info,
}

/// A colored label tag for PosePilot AI.
///
/// Displays a small, rounded chip-like label with optional icon
/// and close button. Useful for categories, statuses, and metadata
/// badges that are not interactive selections.
///
/// Usage:
/// ```dart
/// PPTag(
///   label: 'Beginner',
///   variant: PPTagVariant.success,
///   icon: Icons.star,
///   size: PPTagSize.medium,
/// )
/// ```
class PPTag extends StatelessWidget {
  /// Creates a PosePilot tag.
  const PPTag({
    required this.label,
    super.key,
    this.variant = PPTagVariant.neutral,
    this.size = PPTagSize.medium,
    this.icon,
    this.onClose,
    this.semanticLabel,
  });

  /// The display label text.
  final String label;

  /// The color variant.
  final PPTagVariant variant;

  /// The size of the tag.
  final PPTagSize size;

  /// Optional leading icon.
  final IconData? icon;

  /// Called when the close button is pressed. When non-null, a small
  /// close icon is appended to the tag.
  final VoidCallback? onClose;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  /// Returns (background, foreground) color pair for the variant.
  (Color, Color) _resolveColors() => switch (variant) {
        PPTagVariant.primary => (
            AppColors.primaryContainer,
            AppColors.onPrimaryContainer,
          ),
        PPTagVariant.secondary => (
            AppColors.secondaryContainer,
            AppColors.onSecondaryContainer,
          ),
        PPTagVariant.success => (
            const Color(0xFFD1FAE5),
            AppColors.scoreExcellent,
          ),
        PPTagVariant.warning => (
            AppColors.tertiaryContainer,
            AppColors.onTertiaryContainer,
          ),
        PPTagVariant.error => (
            AppColors.errorContainer,
            AppColors.onErrorContainer,
          ),
        PPTagVariant.neutral => (
            AppColors.surfaceContainerHigh,
            AppColors.onSurface,
          ),
        PPTagVariant.info => (
            const Color(0xFFDBEAFE),
            AppColors.scoreGood,
          ),
      };

  EdgeInsets get _padding => switch (size) {
        PPTagSize.small => const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacing6,
            vertical: AppDimensions.spacing2,
          ),
        PPTagSize.medium => const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacing8,
            vertical: AppDimensions.spacing4,
          ),
        PPTagSize.large => const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacing12,
            vertical: AppDimensions.spacing6,
          ),
      };

  double get _iconSize => switch (size) {
        PPTagSize.small => 12,
        PPTagSize.medium => 14,
        PPTagSize.large => AppDimensions.iconSmall,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (bgColor, fgColor) = _resolveColors();

    final textStyle = switch (size) {
      PPTagSize.small => theme.textTheme.labelSmall,
      PPTagSize.medium => theme.textTheme.bodySmall,
      PPTagSize.large => theme.textTheme.bodyMedium,
    };

    Widget tag = Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppDimensions.borderRadiusRound,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: _iconSize, color: fgColor),
            const SizedBox(width: AppDimensions.spacing4),
          ],
          Text(
            label,
            style: textStyle?.copyWith(
              color: fgColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (onClose != null) ...[
            const SizedBox(width: AppDimensions.spacing4),
            GestureDetector(
              onTap: onClose,
              child: Icon(Icons.close, size: _iconSize, color: fgColor),
            ),
          ],
        ],
      ),
    );

    if (semanticLabel != null) {
      tag = Semantics(
        label: semanticLabel,
        child: tag,
      );
    }

    return tag;
  }
}
