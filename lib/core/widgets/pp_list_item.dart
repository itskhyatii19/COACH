// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A swipe action attached to a [PPListItem].
///
/// Defines an icon, label, color, and callback for a dismissible
/// action revealed when the user swipes the list item.
class PPSwipeAction {
  /// Creates a swipe action.
  const PPSwipeAction({
    required this.icon,
    required this.label,
    required this.onAction,
    this.color,
  });

  /// The icon displayed in the swipe background.
  final IconData icon;

  /// The label displayed below the icon.
  final String label;

  /// Called when the swipe action is confirmed.
  final VoidCallback onAction;

  /// Background color of the swipe region. Falls back to primary.
  final Color? color;
}

/// A Material 3 list item for PosePilot AI.
///
/// Provides a comprehensive list tile with support for overline text,
/// subtitle, three-line layout, leading/trailing widgets, selection
/// and disabled states, chevron indicator, and optional swipe-to-
/// dismiss actions.
///
/// Usage:
/// ```dart
/// PPListItem(
///   title: 'Standing Pose',
///   subtitle: 'Score: 87/100',
///   overline: 'RECENT SESSION',
///   leading: PPAvatar(initials: 'SP'),
///   trailing: PPTag(label: 'Good', variant: PPTagVariant.success),
///   showChevron: true,
///   onTap: () => navigateToDetail(),
/// )
/// ```
class PPListItem extends StatelessWidget {
  /// Creates a PosePilot list item.
  const PPListItem({
    required this.title,
    super.key,
    this.subtitle,
    this.overline,
    this.leading,
    this.trailing,
    this.showChevron = false,
    this.isSelected = false,
    this.enabled = true,
    this.isThreeLine = false,
    this.onTap,
    this.onLongPress,
    this.leadingIcon,
    this.contentPadding,
    this.startSwipeAction,
    this.endSwipeAction,
    this.semanticLabel,
  });

  /// Primary title text.
  final String title;

  /// Optional subtitle text shown below the title.
  final String? subtitle;

  /// Optional overline text shown above the title in uppercase style.
  final String? overline;

  /// Optional leading widget (e.g. avatar, icon container).
  /// Takes precedence over [leadingIcon].
  final Widget? leading;

  /// Optional trailing widget. When [showChevron] is true, a
  /// chevron icon is appended after this widget.
  final Widget? trailing;

  /// Whether to show a trailing chevron-right icon.
  final bool showChevron;

  /// Whether the item is in a selected/highlighted state.
  final bool isSelected;

  /// Whether the item is interactive.
  final bool enabled;

  /// Whether to use three-line layout (allows subtitle to wrap).
  final bool isThreeLine;

  /// Called when the item is tapped.
  final VoidCallback? onTap;

  /// Called when the item is long-pressed.
  final VoidCallback? onLongPress;

  /// Convenience: a leading icon wrapped in an icon container.
  /// Ignored when [leading] is provided.
  final IconData? leadingIcon;

  /// Custom content padding. Falls back to standard list tile padding.
  final EdgeInsetsGeometry? contentPadding;

  /// Swipe action revealed when swiping start-to-end (left to right).
  final PPSwipeAction? startSwipeAction;

  /// Swipe action revealed when swiping end-to-start (right to left).
  final PPSwipeAction? endSwipeAction;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;
    if (leadingIcon != null) {
      return Container(
        width: AppDimensions.avatarMedium,
        height: AppDimensions.avatarMedium,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryContainer
              : AppColors.surfaceContainerHigh,
          shape: BoxShape.circle,
        ),
        child: Icon(
          leadingIcon,
          size: AppDimensions.iconMedium,
          color: isSelected
              ? AppColors.onPrimaryContainer
              : AppColors.onSurfaceVariant,
        ),
      );
    }
    return null;
  }

  Widget? _buildTrailing() {
    final children = <Widget>[];
    if (trailing != null) children.add(trailing!);
    if (showChevron) {
      children.add(
        const Icon(
          Icons.chevron_right,
          size: AppDimensions.iconMedium,
          color: AppColors.onSurfaceVariant,
        ),
      );
    }
    if (children.isEmpty) return null;
    if (children.length == 1) return children.first;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  Widget _buildTitle(ThemeData theme) {
    final titleWidget = Text(
      title,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: enabled ? null : theme.disabledColor,
        fontWeight: isSelected ? FontWeight.w600 : null,
      ),
      maxLines: isThreeLine ? 1 : 2,
      overflow: TextOverflow.ellipsis,
    );

    if (overline == null) return titleWidget;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          overline!,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: AppDimensions.spacing2),
        titleWidget,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget listTile = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: ListTile(
        title: _buildTitle(theme),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                maxLines: isThreeLine ? 2 : 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        leading: _buildLeading(context),
        trailing: _buildTrailing(),
        isThreeLine: isThreeLine && subtitle != null,
        onTap: enabled ? onTap : null,
        onLongPress: enabled ? onLongPress : null,
        selected: isSelected,
        selectedTileColor: AppColors.primaryContainer.withValues(alpha: 0.3),
        contentPadding: contentPadding,
        shape: const RoundedRectangleBorder(
          borderRadius: AppDimensions.borderRadiusMedium,
        ),
      ),
    );

    // Wrap with Dismissible for swipe actions.
    if (startSwipeAction != null || endSwipeAction != null) {
      listTile = Dismissible(
        key: ValueKey(title),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd &&
              startSwipeAction != null) {
            startSwipeAction!.onAction();
          } else if (direction == DismissDirection.endToStart &&
              endSwipeAction != null) {
            endSwipeAction!.onAction();
          }
          return false; // Don't actually dismiss — just trigger action.
        },
        direction: _swipeDirection,
        background: startSwipeAction != null
            ? _buildSwipeBackground(startSwipeAction!, Alignment.centerLeft)
            : null,
        secondaryBackground: endSwipeAction != null
            ? _buildSwipeBackground(endSwipeAction!, Alignment.centerRight)
            : null,
        child: listTile,
      );
    }

    if (semanticLabel != null) {
      listTile = Semantics(
        label: semanticLabel,
        button: onTap != null,
        selected: isSelected,
        enabled: enabled,
        child: listTile,
      );
    }

    return listTile;
  }

  DismissDirection get _swipeDirection {
    if (startSwipeAction != null && endSwipeAction != null) {
      return DismissDirection.horizontal;
    }
    if (startSwipeAction != null) return DismissDirection.startToEnd;
    return DismissDirection.endToStart;
  }

  Widget _buildSwipeBackground(PPSwipeAction action, Alignment alignment) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing24),
      decoration: BoxDecoration(
        color: action.color ?? AppColors.primary,
        borderRadius: AppDimensions.borderRadiusMedium,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(action.icon, color: Colors.white, size: AppDimensions.iconMedium),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            action.label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
