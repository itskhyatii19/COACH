// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The visual variant of a [PPIconButton].
enum PPIconButtonVariant {
  /// Filled background with primary color.
  filled,

  /// Filled background with tonal (secondary container) color.
  filledTonal,

  /// Outlined with a border and transparent background.
  outlined,

  /// Standard icon button with no background or border.
  standard,
}

/// The size of a [PPIconButton].
enum PPIconButtonSize {
  /// Small icon button — 32px with 18px icon.
  small,

  /// Medium icon button — 40px with 24px icon.
  medium,

  /// Large icon button — 48px with 28px icon.
  large,
}

/// A Material 3 icon button for PosePilot AI.
///
/// Supports four visual [PPIconButtonVariant]s, three
/// [PPIconButtonSize]s, optional badge overlay, and tooltip.
///
/// Usage:
/// ```dart
/// PPIconButton(
///   icon: Icons.favorite_outline,
///   onPressed: () => toggleFavorite(),
///   variant: PPIconButtonVariant.filledTonal,
///   tooltip: 'Favorite',
///   badgeCount: 3,
/// )
/// ```
class PPIconButton extends StatelessWidget {
  /// Creates a PosePilot icon button.
  const PPIconButton({
    required this.icon,
    super.key,
    this.onPressed,
    this.variant = PPIconButtonVariant.standard,
    this.size = PPIconButtonSize.medium,
    this.tooltip,
    this.badgeCount,
    this.showBadgeDot = false,
    this.isSelected = false,
    this.selectedIcon,
    this.enabled = true,
    this.semanticLabel,
  });

  /// The icon to display.
  final IconData icon;

  /// Called when the button is pressed.
  final VoidCallback? onPressed;

  /// The visual variant of the button.
  final PPIconButtonVariant variant;

  /// The size of the button.
  final PPIconButtonSize size;

  /// Tooltip text shown on long-press / hover.
  final String? tooltip;

  /// Badge count shown on the top-right corner. When greater than
  /// 99, displays "99+".
  final int? badgeCount;

  /// Whether to show a small dot badge (overridden by [badgeCount]).
  final bool showBadgeDot;

  /// Whether the button is in a selected/toggled state.
  final bool isSelected;

  /// Icon shown when [isSelected] is true.
  final IconData? selectedIcon;

  /// Whether the button is interactive.
  final bool enabled;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  double get _buttonSize => switch (size) {
        PPIconButtonSize.small => 32,
        PPIconButtonSize.medium => 40,
        PPIconButtonSize.large => AppDimensions.touchTargetMin,
      };

  double get _iconSize => switch (size) {
        PPIconButtonSize.small => 18,
        PPIconButtonSize.medium => AppDimensions.iconMedium,
        PPIconButtonSize.large => 28,
      };

  VoidCallback? get _effectiveOnPressed => enabled ? onPressed : null;

  @override
  Widget build(BuildContext context) {
    final effectiveIcon = isSelected && selectedIcon != null
        ? selectedIcon!
        : icon;

    Widget button = SizedBox(
      width: _buttonSize,
      height: _buttonSize,
      child: switch (variant) {
        PPIconButtonVariant.filled => IconButton.filled(
            onPressed: _effectiveOnPressed,
            icon: Icon(effectiveIcon, size: _iconSize),
            isSelected: isSelected,
            tooltip: tooltip,
          ),
        PPIconButtonVariant.filledTonal => IconButton.filledTonal(
            onPressed: _effectiveOnPressed,
            icon: Icon(effectiveIcon, size: _iconSize),
            isSelected: isSelected,
            tooltip: tooltip,
          ),
        PPIconButtonVariant.outlined => IconButton.outlined(
            onPressed: _effectiveOnPressed,
            icon: Icon(effectiveIcon, size: _iconSize),
            isSelected: isSelected,
            tooltip: tooltip,
          ),
        PPIconButtonVariant.standard => IconButton(
            onPressed: _effectiveOnPressed,
            icon: Icon(effectiveIcon, size: _iconSize),
            isSelected: isSelected,
            tooltip: tooltip,
          ),
      },
    );

    // Apply badge overlay.
    if (badgeCount != null && badgeCount! > 0) {
      button = Badge.count(
        count: badgeCount!,
        child: button,
      );
    } else if (showBadgeDot) {
      button = Badge(
        smallSize: 8,
        child: button,
      );
    }

    if (semanticLabel != null) {
      button = Semantics(
        label: semanticLabel,
        button: true,
        child: button,
      );
    }

    return button;
  }
}
