// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The severity level of a [PPSnackBar].
enum PPSnackBarType {
  /// Green success message.
  success,

  /// Red error message.
  error,

  /// Amber warning message.
  warning,

  /// Blue informational message.
  info,
}

/// Utility class for showing consistent snackbars.
///
/// Usage:
/// ```dart
/// PPSnackBar.show(
///   context: context,
///   message: 'Photo saved successfully!',
///   type: PPSnackBarType.success,
/// );
/// ```
abstract final class PPSnackBar {
  /// Shows a snackbar with the given [type] styling.
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> show({
    required BuildContext context,
    required String message,
    PPSnackBarType type = PPSnackBarType.info,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    final (backgroundColor, iconData, iconColor) = switch (type) {
      PPSnackBarType.success => (
        AppColors.scoreExcellent,
        Icons.check_circle_rounded,
        Colors.white,
      ),
      PPSnackBarType.error => (
        AppColors.error,
        Icons.error_rounded,
        Colors.white,
      ),
      PPSnackBarType.warning => (
        AppColors.tertiary,
        Icons.warning_rounded,
        Colors.white,
      ),
      PPSnackBarType.info => (
        AppColors.primary,
        Icons.info_rounded,
        Colors.white,
      ),
    };

    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(iconData, color: iconColor, size: 20),
            const SizedBox(width: AppDimensions.spacing8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppDimensions.borderRadiusMedium,
        ),
        duration: duration,
        margin: const EdgeInsets.all(AppDimensions.spacing16),
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                textColor: Colors.white,
                onPressed: onAction ?? () {},
              )
            : null,
      ),
    );
  }

  /// Convenience method for success messages.
  static void success(BuildContext context, String message) {
    show(context: context, message: message, type: PPSnackBarType.success);
  }

  /// Convenience method for error messages.
  static void error(BuildContext context, String message) {
    show(context: context, message: message, type: PPSnackBarType.error);
  }

  /// Convenience method for warning messages.
  static void warning(BuildContext context, String message) {
    show(context: context, message: message, type: PPSnackBarType.warning);
  }

  /// Convenience method for info messages.
  static void info(BuildContext context, String message) {
    show(context: context, message: message, type: PPSnackBarType.info);
  }
}
