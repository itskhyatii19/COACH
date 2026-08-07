// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The severity variant of a [PPErrorState].
enum PPErrorSeverity {
  /// Critical error — red accent, error icon.
  error,

  /// Non-critical warning — amber accent, warning icon.
  warning,

  /// Offline / connectivity issue — gray accent, cloud-off icon.
  offline,
}

/// A Material 3 error-state widget for PosePilot AI.
///
/// Displays an error illustration or icon, title, description, retry
/// button, optional secondary action, and expandable technical
/// details. Supports three severity variants.
///
/// Usage:
/// ```dart
/// PPErrorState(
///   severity: PPErrorSeverity.offline,
///   title: 'No Connection',
///   description: 'Check your internet connection and try again.',
///   onRetry: () => ref.invalidate(dataProvider),
///   technicalDetails: 'SocketException: Connection refused',
/// )
/// ```
class PPErrorState extends StatefulWidget {
  /// Creates a PosePilot error-state widget.
  const PPErrorState({
    required this.title,
    super.key,
    this.description,
    this.severity = PPErrorSeverity.error,
    this.icon,
    this.illustration,
    this.onRetry,
    this.retryLabel = 'Try Again',
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.technicalDetails,
    this.semanticLabel,
  });

  /// The error title.
  final String title;

  /// Optional description explaining what went wrong.
  final String? description;

  /// The severity variant controlling accent color and default icon.
  final PPErrorSeverity severity;

  /// Custom icon. When null, a default icon based on [severity] is used.
  final IconData? icon;

  /// Custom illustration widget. Overrides [icon].
  final Widget? illustration;

  /// Called when the retry button is pressed.
  final VoidCallback? onRetry;

  /// Label for the retry button. Defaults to `'Try Again'`.
  final String retryLabel;

  /// Label for an optional secondary action.
  final String? secondaryActionLabel;

  /// Called when the secondary action is pressed.
  final VoidCallback? onSecondaryAction;

  /// Optional technical error details shown in an expandable section.
  final String? technicalDetails;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  State<PPErrorState> createState() => _PPErrorStateState();
}

class _PPErrorStateState extends State<PPErrorState> {
  bool _isDetailsExpanded = false;

  IconData get _defaultIcon => switch (widget.severity) {
        PPErrorSeverity.error => Icons.error_outline,
        PPErrorSeverity.warning => Icons.warning_amber_outlined,
        PPErrorSeverity.offline => Icons.cloud_off_outlined,
      };

  Color get _accentColor => switch (widget.severity) {
        PPErrorSeverity.error => AppColors.error,
        PPErrorSeverity.warning => AppColors.tertiary,
        PPErrorSeverity.offline => AppColors.onSurfaceVariant,
      };

  Color get _containerColor => switch (widget.severity) {
        PPErrorSeverity.error => AppColors.errorContainer,
        PPErrorSeverity.warning => AppColors.tertiaryContainer,
        PPErrorSeverity.offline => AppColors.surfaceContainerHigh,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveIcon = widget.icon ?? _defaultIcon;

    Widget content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Illustration or icon.
        if (widget.illustration != null)
          widget.illustration!
        else
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: _containerColor,
              shape: BoxShape.circle,
            ),
            child: Icon(effectiveIcon, size: 48, color: _accentColor),
          ),
        const SizedBox(height: AppDimensions.spacing24),

        // Title.
        Text(
          widget.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),

        // Description.
        if (widget.description != null) ...[
          const SizedBox(height: AppDimensions.spacing8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              widget.description!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],

        // Actions.
        const SizedBox(height: AppDimensions.spacing24),
        if (widget.onRetry != null)
          FilledButton.icon(
            onPressed: widget.onRetry,
            icon: const Icon(Icons.refresh, size: AppDimensions.iconSmall),
            label: Text(widget.retryLabel),
          ),
        if (widget.secondaryActionLabel != null) ...[
          const SizedBox(height: AppDimensions.spacing8),
          TextButton(
            onPressed: widget.onSecondaryAction,
            child: Text(widget.secondaryActionLabel!),
          ),
        ],

        // Technical details.
        if (widget.technicalDetails != null) ...[
          const SizedBox(height: AppDimensions.spacing16),
          _buildTechnicalDetails(theme),
        ],
      ],
    );

    content = Padding(
      padding: const EdgeInsets.all(AppDimensions.spacing32),
      child: Center(child: content),
    );

    if (widget.semanticLabel != null) {
      content = Semantics(
        label: widget.semanticLabel,
        child: content,
      );
    }

    return content;
  }

  Widget _buildTechnicalDetails(ThemeData theme) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () =>
                setState(() => _isDetailsExpanded = !_isDetailsExpanded),
            borderRadius: AppDimensions.borderRadiusSmall,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppDimensions.spacing4,
                horizontal: AppDimensions.spacing8,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Technical Details',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacing4),
                  Icon(
                    _isDetailsExpanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    size: AppDimensions.iconSmall,
                    color: AppColors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: AppDimensions.spacing8),
              padding: const EdgeInsets.all(AppDimensions.spacing12),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: AppDimensions.borderRadiusMedium,
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: SelectableText(
                widget.technicalDetails!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontFamily: 'monospace',
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
            crossFadeState: _isDetailsExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
