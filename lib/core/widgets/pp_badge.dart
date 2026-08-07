// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The type of a [PPBadge].
enum PPBadgeType {
  /// Small dot indicator (no text).
  dot,

  /// Numeric count badge.
  count,

  /// Status indicator (e.g. online/offline/away).
  status,
}

/// Status values for [PPBadgeType.status].
enum PPBadgeStatus {
  /// Green — user is online or item is active.
  online,

  /// Gray — user is offline or item is inactive.
  offline,

  /// Amber — user is away or item is pending.
  away,

  /// Red — user is busy or item has errors.
  busy,
}

/// A Material 3 badge for PosePilot AI.
///
/// Can be used as a dot indicator, numeric count badge, or status
/// badge. Designed to be overlaid on icons, avatars, or other
/// widgets using a [Stack] with [Positioned] for correct corner placement.
///
/// Usage:
/// ```dart
/// // Count badge on an icon.
/// PPBadge(
///   type: PPBadgeType.count,
///   count: 5,
///   child: Icon(Icons.notifications_outlined),
/// )
///
/// // Status dot on an avatar.
/// PPBadge.status(
///   status: PPBadgeStatus.online,
///   child: CircleAvatar(child: Text('AB')),
/// )
/// ```
class PPBadge extends StatelessWidget {
  /// Creates a PosePilot badge.
  const PPBadge({
    super.key,
    this.type = PPBadgeType.dot,
    this.count,
    this.status,
    this.color,
    this.child,
    this.semanticLabel,
  });

  /// Creates a count badge.
  const PPBadge.count({
    required int this.count,
    super.key,
    this.child,
    this.color,
    this.semanticLabel,
  }) : type = PPBadgeType.count,
       status = null;

  /// Creates a status badge.
  const PPBadge.status({
    required PPBadgeStatus this.status,
    super.key,
    this.child,
    this.color,
    this.semanticLabel,
  }) : type = PPBadgeType.status,
       count = null;

  /// The badge type.
  final PPBadgeType type;

  /// Numeric count for [PPBadgeType.count]. Displays "99+" when
  /// exceeding 99.
  final int? count;

  /// Status for [PPBadgeType.status].
  final PPBadgeStatus? status;

  /// Custom badge color. Falls back to contextual color.
  final Color? color;

  /// The widget the badge is overlaid on.
  final Widget? child;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  Color _resolveColor() {
    if (color != null) return color!;
    return switch (type) {
      PPBadgeType.dot => AppColors.error,
      PPBadgeType.count => AppColors.error,
      PPBadgeType.status => _statusColor,
    };
  }

  Color get _statusColor => switch (status) {
        PPBadgeStatus.online => AppColors.scoreExcellent,
        PPBadgeStatus.offline => AppColors.onSurfaceVariant,
        PPBadgeStatus.away => AppColors.tertiary,
        PPBadgeStatus.busy => AppColors.error,
        null => AppColors.onSurfaceVariant,
      };

  String? get _countText {
    if (type != PPBadgeType.count || count == null) return null;
    if (count! <= 0) return null;
    return count! > 99 ? '99+' : count.toString();
  }

  double get _badgeSize => switch (type) {
        PPBadgeType.dot => 8,
        PPBadgeType.count => 18,
        PPBadgeType.status => 12,
      };

  @override
  Widget build(BuildContext context) {
    final badgeColor = _resolveColor();
    final countText = _countText;

    // Build badge indicator.
    Widget badge;
    switch (type) {
      case PPBadgeType.dot:
        badge = Container(
          width: _badgeSize,
          height: _badgeSize,
          decoration: BoxDecoration(
            color: badgeColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: Theme.of(context).colorScheme.surface,
              width: 1.5,
            ),
          ),
        );
      case PPBadgeType.count:
        if (countText == null) {
          return child ?? const SizedBox.shrink();
        }
        badge = Container(
          height: _badgeSize,
          constraints: const BoxConstraints(minWidth: 18),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spacing4,
          ),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: AppDimensions.borderRadiusRound,
            border: Border.all(
              color: Theme.of(context).colorScheme.surface,
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              countText,
              style: const TextStyle(
                color: AppColors.onError,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        );
      case PPBadgeType.status:
        badge = Container(
          width: _badgeSize,
          height: _badgeSize,
          decoration: BoxDecoration(
            color: badgeColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: Theme.of(context).colorScheme.surface,
              width: 2,
            ),
          ),
        );
    }

    if (semanticLabel != null) {
      badge = Semantics(
        label: semanticLabel,
        child: badge,
      );
    }

    if (child == null) return badge;

    // Overlay badge on the child widget.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child!,
        Positioned(
          top: -2,
          right: -2,
          child: badge,
        ),
      ],
    );
  }
}
