// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The visual variant of a [PPButton].
enum PPButtonVariant {
  /// Filled button with primary background.
  primary,

  /// Filled button with secondary background.
  secondary,

  /// Button with an outline border.
  outlined,

  /// Text-only button with no background or border.
  text,

  /// Danger button for destructive actions.
  danger,
}

/// The size of a [PPButton].
enum PPButtonSize {
  /// Small button (36px height).
  small,

  /// Default button (48px height).
  medium,

  /// Large button (56px height).
  large,
}

/// A design-system button for PosePilot AI.
///
/// Supports multiple [PPButtonVariant]s and [PPButtonSize]s.
/// Handles loading state with a built-in progress indicator.
///
/// Usage:
/// ```dart
/// PPButton(
///   label: 'Start Coaching',
///   onPressed: () => startCoaching(),
///   variant: PPButtonVariant.primary,
///   size: PPButtonSize.large,
///   icon: Icons.camera_alt,
/// )
/// ```
class PPButton extends StatelessWidget {
  /// Creates a PosePilot design-system button.
  const PPButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = PPButtonVariant.primary,
    this.size = PPButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isExpanded = true,
    this.isEnabled = true,
  });

  /// The button label text.
  final String label;

  /// Callback when the button is pressed.
  /// Disabled when [isLoading] is true or [isEnabled] is false.
  final VoidCallback? onPressed;

  /// The visual variant of the button.
  final PPButtonVariant variant;

  /// The size of the button.
  final PPButtonSize size;

  /// Optional leading icon.
  final IconData? icon;

  /// Whether the button is in a loading state.
  final bool isLoading;

  /// Whether the button fills its parent width.
  final bool isExpanded;

  /// Whether the button is enabled.
  final bool isEnabled;

  double get _height => switch (size) {
    PPButtonSize.small => AppDimensions.buttonHeightSmall,
    PPButtonSize.medium => AppDimensions.buttonHeightMedium,
    PPButtonSize.large => AppDimensions.buttonHeightLarge,
  };

  VoidCallback? get _effectiveOnPressed =>
      isLoading || !isEnabled ? null : onPressed;

  @override
  Widget build(BuildContext context) {
    final child = _buildContent(context);

    return SizedBox(
      width: isExpanded ? double.infinity : null,
      height: _height,
      child: switch (variant) {
        PPButtonVariant.primary => ElevatedButton(
          onPressed: _effectiveOnPressed,
          child: child,
        ),
        PPButtonVariant.secondary => ElevatedButton(
          onPressed: _effectiveOnPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.onSecondary,
          ),
          child: child,
        ),
        PPButtonVariant.outlined => OutlinedButton(
          onPressed: _effectiveOnPressed,
          child: child,
        ),
        PPButtonVariant.text => TextButton(
          onPressed: _effectiveOnPressed,
          child: child,
        ),
        PPButtonVariant.danger => ElevatedButton(
          onPressed: _effectiveOnPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: AppColors.onError,
          ),
          child: child,
        ),
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: variant == PPButtonVariant.outlined ||
                  variant == PPButtonVariant.text
              ? AppColors.primary
              : AppColors.onPrimary,
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: AppDimensions.spacing8),
          Text(label),
        ],
      );
    }

    return Text(label);
  }
}
