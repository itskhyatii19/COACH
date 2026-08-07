// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The size of a [PPFab].
enum PPFabSize {
  /// Small FAB — 40px.
  small,

  /// Standard FAB — 56px.
  standard,

  /// Large FAB — 96px with 36px icon.
  large,
}

/// A Material 3 Floating Action Button for PosePilot AI.
///
/// Supports small, standard, and large sizes as well as an
/// extended variant with icon + label. Includes an optional
/// loading state and hero animation tag.
///
/// Usage:
/// ```dart
/// PPFab(
///   icon: Icons.camera_alt,
///   onPressed: () => startSession(),
///   label: 'Start Session',
///   isExtended: true,
/// )
/// ```
class PPFab extends StatelessWidget {
  /// Creates a PosePilot floating action button.
  const PPFab({
    required this.icon,
    super.key,
    this.onPressed,
    this.label,
    this.size = PPFabSize.standard,
    this.isExtended = false,
    this.isLoading = false,
    this.heroTag,
    this.tooltip,
    this.backgroundColor,
    this.foregroundColor,
    this.semanticLabel,
  });

  /// The icon to display.
  final IconData icon;

  /// Called when the FAB is pressed.
  final VoidCallback? onPressed;

  /// Text label — only visible when [isExtended] is true.
  final String? label;

  /// The size of the FAB. Ignored when [isExtended] is true.
  final PPFabSize size;

  /// Whether to render as an extended FAB with icon + label.
  final bool isExtended;

  /// Whether the FAB is in a loading state. Shows a circular
  /// progress indicator instead of the icon.
  final bool isLoading;

  /// Hero animation tag. Each FAB in the widget tree must have a
  /// unique tag if a hero transition is desired.
  final Object? heroTag;

  /// Tooltip text shown on long-press / hover.
  final String? tooltip;

  /// Custom background color. Falls back to theme primary.
  final Color? backgroundColor;

  /// Custom foreground (icon/label) color.
  final Color? foregroundColor;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  VoidCallback? get _effectiveOnPressed =>
      isLoading ? null : onPressed;

  double get _iconSize => switch (size) {
        PPFabSize.small => AppDimensions.iconMedium,
        PPFabSize.standard => AppDimensions.iconMedium,
        PPFabSize.large => 36,
      };

  Widget _buildIcon() {
    if (isLoading) {
      return SizedBox(
        width: AppDimensions.iconMedium,
        height: AppDimensions.iconMedium,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: foregroundColor ?? AppColors.onPrimary,
        ),
      );
    }
    return Icon(icon, size: _iconSize);
  }

  @override
  Widget build(BuildContext context) {
    Widget fab;

    if (isExtended && label != null) {
      fab = FloatingActionButton.extended(
        onPressed: _effectiveOnPressed,
        icon: _buildIcon(),
        label: Text(label!),
        heroTag: heroTag,
        tooltip: tooltip,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      );
    } else {
      fab = switch (size) {
        PPFabSize.small => FloatingActionButton.small(
            onPressed: _effectiveOnPressed,
            heroTag: heroTag,
            tooltip: tooltip,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            child: _buildIcon(),
          ),
        PPFabSize.standard => FloatingActionButton(
            onPressed: _effectiveOnPressed,
            heroTag: heroTag,
            tooltip: tooltip,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            child: _buildIcon(),
          ),
        PPFabSize.large => FloatingActionButton.large(
            onPressed: _effectiveOnPressed,
            heroTag: heroTag,
            tooltip: tooltip,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            child: _buildIcon(),
          ),
      };
    }

    if (semanticLabel != null) {
      fab = Semantics(
        label: semanticLabel,
        button: true,
        child: fab,
      );
    }

    return fab;
  }
}
