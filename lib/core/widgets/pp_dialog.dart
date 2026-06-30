// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// Utility class for showing consistent dialogs.
///
/// Provides static methods for common dialog patterns.
abstract final class PPDialog {
  /// Shows a confirmation dialog with confirm/cancel actions.
  ///
  /// Returns `true` if the user confirms, `false` otherwise.
  static Future<bool> showConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: isDangerous
                ? TextButton.styleFrom(foregroundColor: AppColors.error)
                : null,
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Shows an informational dialog with a single dismiss button.
  static Future<void> showInfo({
    required BuildContext context,
    required String title,
    required String message,
    String dismissLabel = 'OK',
    IconData? icon,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: icon != null
            ? Icon(icon, size: AppDimensions.iconXLarge)
            : null,
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(dismissLabel),
          ),
        ],
      ),
    );
  }

  /// Shows an error dialog with appropriate styling.
  static Future<void> showError({
    required BuildContext context,
    required String message,
    String title = 'Error',
    String dismissLabel = 'OK',
  }) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.error_outline_rounded,
          color: AppColors.error,
          size: AppDimensions.iconXLarge,
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(dismissLabel),
          ),
        ],
      ),
    );
  }

  /// Shows a custom dialog with a builder.
  static Future<T?> showCustom<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }
}
