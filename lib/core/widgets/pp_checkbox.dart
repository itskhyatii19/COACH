// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';

/// A Material 3 checkbox with optional title, subtitle, and error styling.
///
/// Wraps [CheckboxListTile.adaptive] with PosePilot design-system tokens
/// for consistent look-and-feel across the app.
///
/// Usage:
/// ```dart
/// PPCheckbox(
///   value: agreedToTerms,
///   onChanged: (v) => setState(() => agreedToTerms = v ?? false),
///   title: 'I agree to the Terms of Service',
///   subtitle: 'Read our terms and privacy policy',
/// )
/// ```
class PPCheckbox extends StatelessWidget {
  /// Creates a PosePilot checkbox tile.
  const PPCheckbox({
    required this.value,
    super.key,
    this.onChanged,
    this.title,
    this.subtitle,
    this.titleWidget,
    this.enabled = true,
    this.isError = false,
    this.tristate = false,
    this.semanticLabel,
  });

  /// Whether the checkbox is checked.
  final bool value;

  /// Called when the checkbox state changes.
  final ValueChanged<bool?>? onChanged;

  /// Main label text. Ignored if [titleWidget] is provided.
  final String? title;

  /// Secondary text below the title.
  final String? subtitle;

  /// Custom widget for the title area. Overrides [title].
  final Widget? titleWidget;

  /// Whether the checkbox is interactive.
  final bool enabled;

  /// Whether to apply error styling (red active color).
  final bool isError;

  /// Whether the checkbox supports a third indeterminate state.
  final bool tristate;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = isError ? AppColors.error : AppColors.primary;

    var titleContent = titleWidget;
    if (titleContent == null && title != null) {
      titleContent = Text(
        title!,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: enabled ? null : theme.disabledColor,
        ),
      );
    }

    Widget? subtitleContent;
    if (subtitle != null) {
      subtitleContent = Text(
        subtitle!,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    Widget checkbox = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: CheckboxListTile.adaptive(
        value: value,
        onChanged: enabled ? onChanged : null,
        title: titleContent,
        subtitle: subtitleContent,
        activeColor: activeColor,
        tristate: tristate,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        dense: true,
      ),
    );

    if (semanticLabel != null) {
      checkbox = Semantics(
        label: semanticLabel,
        checked: value,
        child: checkbox,
      );
    }

    return checkbox;
  }
}
