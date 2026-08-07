// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The layout mode of a [PPEmptyState].
enum PPEmptyStateLayout {
  /// Full-page centered layout with generous spacing.
  fullPage,

  /// Compact inline layout for embedding in lists or cards.
  compact,
}

/// A Material 3 empty-state placeholder for PosePilot AI.
///
/// Displays an illustration or icon, title, description, and optional
/// action buttons when a view has no content to show.
///
/// Usage:
/// ```dart
/// PPEmptyState(
///   icon: Icons.fitness_center_outlined,
///   title: 'No Sessions Yet',
///   description: 'Start your first coaching session to see results here.',
///   primaryActionLabel: 'Start Session',
///   onPrimaryAction: () => navigateToCamera(),
/// )
/// ```
class PPEmptyState extends StatelessWidget {
  /// Creates a PosePilot empty-state widget.
  const PPEmptyState({
    required this.title,
    super.key,
    this.description,
    this.icon,
    this.illustration,
    this.iconSize = 64,
    this.iconColor,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.layout = PPEmptyStateLayout.fullPage,
    this.semanticLabel,
  });

  /// The title text.
  final String title;

  /// Optional description text below the title.
  final String? description;

  /// Icon displayed above the title. Ignored when [illustration]
  /// is provided.
  final IconData? icon;

  /// Custom illustration widget. Overrides [icon].
  final Widget? illustration;

  /// Size of the icon. Ignored when [illustration] is provided.
  final double iconSize;

  /// Color of the icon. Falls back to `onSurfaceVariant`.
  final Color? iconColor;

  /// Label for the primary action button.
  final String? primaryActionLabel;

  /// Called when the primary action button is pressed.
  final VoidCallback? onPrimaryAction;

  /// Label for the secondary action button.
  final String? secondaryActionLabel;

  /// Called when the secondary action button is pressed.
  final VoidCallback? onSecondaryAction;

  /// The layout mode — full-page or compact.
  final PPEmptyStateLayout layout;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  bool get _isCompact => layout == PPEmptyStateLayout.compact;

  double get _verticalSpacing =>
      _isCompact ? AppDimensions.spacing12 : AppDimensions.spacing24;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: _isCompact ? MainAxisSize.min : MainAxisSize.max,
      children: [
        // Illustration or icon.
        if (illustration != null)
          illustration!
        else if (icon != null)
          Container(
            width: iconSize + 32,
            height: iconSize + 32,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: iconColor ?? AppColors.onSurfaceVariant,
            ),
          ),
        if (icon != null || illustration != null)
          SizedBox(height: _verticalSpacing),

        // Title.
        Text(
          title,
          style: (_isCompact
                  ? theme.textTheme.titleMedium
                  : theme.textTheme.headlineSmall)
              ?.copyWith(fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),

        // Description.
        if (description != null) ...[
          const SizedBox(height: AppDimensions.spacing8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              description!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],

        // Actions.
        if (primaryActionLabel != null || secondaryActionLabel != null) ...[
          SizedBox(height: _verticalSpacing),
          if (primaryActionLabel != null)
            FilledButton(
              onPressed: onPrimaryAction,
              child: Text(primaryActionLabel!),
            ),
          if (secondaryActionLabel != null) ...[
            const SizedBox(height: AppDimensions.spacing8),
            TextButton(
              onPressed: onSecondaryAction,
              child: Text(secondaryActionLabel!),
            ),
          ],
        ],
      ],
    );

    if (!_isCompact) {
      content = Padding(
        padding: const EdgeInsets.all(AppDimensions.spacing32),
        child: Center(child: content),
      );
    } else {
      content = Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.spacing16,
          horizontal: AppDimensions.spacing24,
        ),
        child: content,
      );
    }

    if (semanticLabel != null) {
      content = Semantics(
        label: semanticLabel,
        child: content,
      );
    }

    return content;
  }
}
