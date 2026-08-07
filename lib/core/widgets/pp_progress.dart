// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A Material 3 progress indicator for PosePilot AI.
///
/// Supports both linear and circular shapes, determinate and
/// indeterminate modes, with optional percentage text and label.
///
/// Usage:
/// ```dart
/// // Determinate linear progress with label.
/// PPProgress(
///   value: 0.65,
///   label: 'Uploading...',
///   showPercentage: true,
/// )
///
/// // Indeterminate circular progress.
/// PPProgress.circular()
/// ```
class PPProgress extends StatelessWidget {
  /// Creates a linear progress indicator.
  const PPProgress({
    super.key,
    this.value,
    this.label,
    this.showPercentage = false,
    this.color,
    this.trackColor,
    this.height = 4,
    this.borderRadius,
    this.semanticLabel,
  }) : _isCircular = false,
       _circularSize = 0,
       _strokeWidth = 0;

  /// Creates a circular progress indicator.
  const PPProgress.circular({
    super.key,
    this.value,
    this.label,
    this.showPercentage = false,
    this.color,
    this.trackColor,
    double size = 40,
    double strokeWidth = 3.5,
    this.semanticLabel,
  }) : _isCircular = true,
       _circularSize = size,
       _strokeWidth = strokeWidth,
       height = 0,
       borderRadius = null;

  /// The progress value between 0.0 and 1.0.
  /// When `null`, the indicator is indeterminate.
  final double? value;

  /// Optional label shown above a linear indicator or below a
  /// circular indicator.
  final String? label;

  /// Whether to display the percentage text (e.g. "65%").
  final bool showPercentage;

  /// Custom active track color. Falls back to theme primary.
  final Color? color;

  /// Custom inactive track color.
  final Color? trackColor;

  /// Height of the linear track. Ignored for circular.
  final double height;

  /// Border radius of the linear track. Defaults to fully rounded.
  final BorderRadiusGeometry? borderRadius;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  final bool _isCircular;
  final double _circularSize;
  final double _strokeWidth;

  String? get _percentageText {
    if (!showPercentage || value == null) return null;
    return '${(value! * 100).round()}%';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor = color ?? AppColors.primary;
    final effectiveTrackColor =
        trackColor ?? AppColors.outlineVariant;

    if (_isCircular) {
      return _buildCircular(theme, effectiveColor, effectiveTrackColor);
    }
    return _buildLinear(theme, effectiveColor, effectiveTrackColor);
  }

  Widget _buildLinear(
    ThemeData theme,
    Color activeColor,
    Color inactiveColor,
  ) {
    Widget indicator = ClipRRect(
      borderRadius:
          borderRadius ?? AppDimensions.borderRadiusRound,
      child: SizedBox(
        height: height,
        child: value != null
            ? LinearProgressIndicator(
                value: value,
                color: activeColor,
                backgroundColor: inactiveColor,
                minHeight: height,
              )
            : LinearProgressIndicator(
                color: activeColor,
                backgroundColor: inactiveColor,
                minHeight: height,
              ),
      ),
    );

    final hasAboveContent = label != null || _percentageText != null;

    if (hasAboveContent) {
      indicator = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (label != null)
                Expanded(
                  child: Text(
                    label!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (_percentageText != null)
                Padding(
                  padding: const EdgeInsets.only(
                    left: AppDimensions.spacing8,
                  ),
                  child: Text(
                    _percentageText!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing6),
          indicator,
        ],
      );
    }

    if (semanticLabel != null) {
      indicator = Semantics(
        label: semanticLabel,
        value: _percentageText,
        child: indicator,
      );
    }

    return indicator;
  }

  Widget _buildCircular(
    ThemeData theme,
    Color activeColor,
    Color inactiveColor,
  ) {
    Widget indicator = SizedBox(
      width: _circularSize,
      height: _circularSize,
      child: value != null
          ? CircularProgressIndicator(
              value: value,
              color: activeColor,
              backgroundColor: inactiveColor,
              strokeWidth: _strokeWidth,
            )
          : CircularProgressIndicator(
              color: activeColor,
              backgroundColor: inactiveColor,
              strokeWidth: _strokeWidth,
            ),
    );

    // Overlay percentage text in the center.
    if (_percentageText != null) {
      indicator = Stack(
        alignment: Alignment.center,
        children: [
          indicator,
          Text(
            _percentageText!,
            style: theme.textTheme.labelSmall?.copyWith(
              fontSize: _circularSize * 0.22,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      );
    }

    if (label != null) {
      indicator = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          indicator,
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            label!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      );
    }

    if (semanticLabel != null) {
      indicator = Semantics(
        label: semanticLabel,
        value: _percentageText,
        child: indicator,
      );
    }

    return indicator;
  }
}
