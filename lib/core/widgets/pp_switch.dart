// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';

/// A Material 3 switch with optional title, subtitle, and disabled state.
///
/// Wraps [SwitchListTile.adaptive] with PosePilot design-system tokens.
///
/// Usage:
/// ```dart
/// PPSwitch(
///   value: isDarkMode,
///   onChanged: (v) => ref.read(themeProvider.notifier).toggle(),
///   title: 'Dark Mode',
///   subtitle: 'Reduce eye strain in low-light conditions',
/// )
/// ```
class PPSwitch extends StatelessWidget {
  /// Creates a PosePilot switch tile.
  const PPSwitch({
    required this.value,
    super.key,
    this.onChanged,
    this.title,
    this.subtitle,
    this.titleWidget,
    this.enabled = true,
    this.semanticLabel,
  });

  /// Whether the switch is on.
  final bool value;

  /// Called when the switch is toggled.
  final ValueChanged<bool>? onChanged;

  /// Main label text. Ignored if [titleWidget] is provided.
  final String? title;

  /// Secondary text below the title.
  final String? subtitle;

  /// Custom widget for the title area. Overrides [title].
  final Widget? titleWidget;

  /// Whether the switch is interactive.
  final bool enabled;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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

    Widget switchTile = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: SwitchListTile.adaptive(
        value: value,
        onChanged: enabled ? onChanged : null,
        title: titleContent,
        subtitle: subtitleContent,
        activeTrackColor: AppColors.primary,
        contentPadding: EdgeInsets.zero,
        dense: true,
      ),
    );

    if (semanticLabel != null) {
      switchTile = Semantics(
        label: semanticLabel,
        toggled: value,
        child: switchTile,
      );
    }

    return switchTile;
  }
}
