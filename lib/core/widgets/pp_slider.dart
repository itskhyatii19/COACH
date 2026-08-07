// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A Material 3 slider with optional prefix/suffix labels and
/// semantic formatting for screen readers.
///
/// Wraps [Slider.adaptive] with PosePilot design-system tokens.
///
/// Usage:
/// ```dart
/// PPSlider(
///   value: sensitivity,
///   onChanged: (v) => setState(() => sensitivity = v),
///   min: 0,
///   max: 100,
///   divisions: 10,
///   label: '${sensitivity.round()}%',
///   prefixLabel: 'Low',
///   suffixLabel: 'High',
///   semanticFormatter: (v) => '${v.round()} percent',
/// )
/// ```
class PPSlider extends StatelessWidget {
  /// Creates a PosePilot slider.
  const PPSlider({
    required this.value,
    super.key,
    this.onChanged,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.label,
    this.showValueIndicator = true,
    this.enabled = true,
    this.semanticFormatter,
    this.prefixLabel,
    this.suffixLabel,
  });

  /// The current slider value. Must be between [min] and [max].
  final double value;

  /// Called when the slider value changes.
  final ValueChanged<double>? onChanged;

  /// The minimum slider value.
  final double min;

  /// The maximum slider value.
  final double max;

  /// The number of discrete divisions. When `null`, the slider
  /// is continuous.
  final int? divisions;

  /// The value indicator label (shown in the tooltip bubble).
  final String? label;

  /// Whether to show the value indicator tooltip on interaction.
  final bool showValueIndicator;

  /// Whether the slider is interactive.
  final bool enabled;

  /// Formats the value for screen reader announcements.
  final String Function(double)? semanticFormatter;

  /// Label displayed at the minimum end of the slider.
  final String? prefixLabel;

  /// Label displayed at the maximum end of the slider.
  final String? suffixLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasLabels = prefixLabel != null || suffixLabel != null;

    Widget slider = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: SliderTheme(
        data: SliderThemeData(
          activeTrackColor: AppColors.primary,
          inactiveTrackColor: AppColors.outlineVariant,
          thumbColor: AppColors.primary,
          overlayColor: AppColors.primary.withValues(alpha: 0.12),
          valueIndicatorColor: AppColors.primary,
          showValueIndicator: showValueIndicator
              ? ShowValueIndicator.onDrag
              : ShowValueIndicator.never,
        ),
        child: Slider.adaptive(
          value: value,
          onChanged: enabled ? onChanged : null,
          min: min,
          max: max,
          divisions: divisions,
          label: label,
          semanticFormatterCallback: semanticFormatter,
        ),
      ),
    );

    if (hasLabels) {
      slider = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          slider,
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spacing16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (prefixLabel != null)
                  Text(
                    prefixLabel!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  const SizedBox.shrink(),
                if (suffixLabel != null)
                  Text(
                    suffixLabel!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      );
    }

    return slider;
  }
}
