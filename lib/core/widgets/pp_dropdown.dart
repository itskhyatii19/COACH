// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A data model for a single dropdown item in [PPDropdown].
///
/// Carries a typed [value], display [label], and optional [icon]
/// and [subtitle] for richer item rendering.
class PPDropdownItem<T> {
  /// Creates a dropdown item.
  const PPDropdownItem({
    required this.value,
    required this.label,
    this.icon,
    this.subtitle,
    this.enabled = true,
  });

  /// The typed value this item represents.
  final T value;

  /// The display label shown in the dropdown.
  final String label;

  /// Optional leading icon for the item.
  final IconData? icon;

  /// Optional secondary text shown below the label.
  final String? subtitle;

  /// Whether this item is selectable.
  final bool enabled;
}

/// A Material 3 dropdown for PosePilot AI with icon and subtitle support.
///
/// Wraps [DropdownButtonFormField] with design-system styling,
/// validation, and accessibility.
///
/// Usage:
/// ```dart
/// PPDropdown<String>(
///   label: 'Experience Level',
///   hint: 'Select your level',
///   value: selectedLevel,
///   items: [
///     PPDropdownItem(value: 'beginner', label: 'Beginner', icon: Icons.star_border),
///     PPDropdownItem(value: 'intermediate', label: 'Intermediate', icon: Icons.star_half),
///     PPDropdownItem(value: 'advanced', label: 'Advanced', icon: Icons.star),
///   ],
///   onChanged: (value) => setState(() => selectedLevel = value),
/// )
/// ```
class PPDropdown<T> extends StatelessWidget {
  /// Creates a PosePilot dropdown.
  const PPDropdown({
    required this.items,
    super.key,
    this.value,
    this.onChanged,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.validator,
    this.enabled = true,
    this.isExpanded = true,
    this.prefixIcon,
    this.semanticLabel,
  });

  /// The list of selectable items.
  final List<PPDropdownItem<T>> items;

  /// The currently selected value. Must match one of the items' values
  /// or be `null`.
  final T? value;

  /// Called when the selection changes.
  final ValueChanged<T?>? onChanged;

  /// Floating label text.
  final String? label;

  /// Hint text shown when nothing is selected.
  final String? hint;

  /// Helper text below the field.
  final String? helperText;

  /// Error text below the field.
  final String? errorText;

  /// Form validation callback.
  final FormFieldValidator<T>? validator;

  /// Whether the dropdown is interactive.
  final bool enabled;

  /// Whether the dropdown fills its parent width.
  final bool isExpanded;

  /// Leading icon inside the field.
  final IconData? prefixIcon;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget dropdown = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: DropdownButtonFormField<T>(
        initialValue: value,
        onChanged: enabled ? onChanged : null,
        validator: validator,
        isExpanded: isExpanded,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          helperText: helperText,
          helperMaxLines: 2,
          errorText: errorText,
          errorMaxLines: 2,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        ),
        items: items.map((item) {
          return DropdownMenuItem<T>(
            value: item.value,
            enabled: item.enabled,
            child: Row(
              children: [
                if (item.icon != null) ...[
                  Icon(
                    item.icon,
                    size: AppDimensions.iconMedium,
                    color: item.enabled
                        ? theme.colorScheme.onSurface
                        : theme.disabledColor,
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item.label,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: item.enabled
                              ? null
                              : theme.disabledColor,
                        ),
                      ),
                      if (item.subtitle != null)
                        Text(
                          item.subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );

    if (semanticLabel != null) {
      dropdown = Semantics(
        label: semanticLabel,
        child: dropdown,
      );
    }

    return dropdown;
  }
}
