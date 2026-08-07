// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A data model for a single radio option in [PPRadioGroup].
class PPRadioOption<T> {
  /// Creates a radio option.
  const PPRadioOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.enabled = true,
  });

  /// The typed value this option represents.
  final T value;

  /// The display label for this option.
  final String label;

  /// Optional secondary text shown below the label.
  final String? subtitle;

  /// Whether this option is selectable.
  final bool enabled;
}

/// A Material 3 radio button group for PosePilot AI.
///
/// Renders a vertical list of [RadioListTile]s from the provided
/// [options]. Supports an optional group [label], error text, and
/// accessibility semantics.
///
/// Usage:
/// ```dart
/// PPRadioGroup<String>(
///   label: 'Gender',
///   options: [
///     PPRadioOption(value: 'male', label: 'Male'),
///     PPRadioOption(value: 'female', label: 'Female'),
///     PPRadioOption(value: 'other', label: 'Other'),
///   ],
///   value: selectedGender,
///   onChanged: (v) => setState(() => selectedGender = v),
/// )
/// ```
class PPRadioGroup<T> extends StatelessWidget {
  /// Creates a PosePilot radio button group.
  const PPRadioGroup({
    required this.options,
    super.key,
    this.value,
    this.onChanged,
    this.label,
    this.errorText,
    this.enabled = true,
    this.semanticLabel,
  });

  /// The list of radio options to display.
  final List<PPRadioOption<T>> options;

  /// The currently selected value.
  final T? value;

  /// Called when the selection changes.
  final ValueChanged<T?>? onChanged;

  /// Group label shown above the radio options.
  final String? label;

  /// Error text shown below the radio group.
  final String? errorText;

  /// Whether the entire group is interactive.
  final bool enabled;

  /// Accessibility label for the group.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget group = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: RadioGroup<T>(
        groupValue: value,
        onChanged: enabled && onChanged != null ? onChanged! : (_) {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null) ...[
              Text(
                label!,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppDimensions.spacing8),
            ],
            ...options.map((option) {
              final isOptionEnabled = enabled && option.enabled;
              return RadioListTile<T>(
                value: option.value,
                toggleable: isOptionEnabled,
                title: Text(
                  option.label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: isOptionEnabled ? null : theme.disabledColor,
                  ),
                ),
                subtitle: option.subtitle != null
                    ? Text(
                        option.subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      )
                    : null,
                activeColor: AppColors.primary,
                contentPadding: EdgeInsets.zero,
                dense: true,
              );
            }),
            if (errorText != null) ...[
              const SizedBox(height: AppDimensions.spacing4),
              Padding(
                padding: const EdgeInsets.only(left: AppDimensions.spacing16),
                child: Text(
                  errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (semanticLabel != null) {
      group = Semantics(
        label: semanticLabel,
        child: group,
      );
    }

    return group;
  }
}
