// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The size of a [PPAvatar].
enum PPAvatarSize {
  /// Extra-small avatar — 24px. Inline mentions.
  xs,

  /// Small avatar — 32px. List items.
  sm,

  /// Medium avatar — 40px. Cards and comments.
  md,

  /// Large avatar — 56px. Profile headers.
  lg,

  /// Extra-large avatar — 80px. Profile pages.
  xl,

  /// Hero avatar — 120px. Onboarding and profile edit.
  hero,
}

/// Online/offline status for [PPAvatar].
enum PPAvatarStatus {
  /// Green dot — user is online.
  online,

  /// Gray dot — user is offline.
  offline,

  /// Amber dot — user is away.
  away,

  /// Red dot — user is busy.
  busy,
}

/// A Material 3 avatar for PosePilot AI.
///
/// Supports network images, asset images, text initials, and icon
/// fallback. Optional status dot indicator and badge overlay.
///
/// Usage:
/// ```dart
/// PPAvatar(
///   imageUrl: user.photoUrl,
///   initials: 'AB',
///   size: PPAvatarSize.lg,
///   status: PPAvatarStatus.online,
/// )
/// ```
class PPAvatar extends StatelessWidget {
  /// Creates a PosePilot avatar.
  const PPAvatar({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.initials,
    this.fallbackIcon = Icons.person,
    this.size = PPAvatarSize.md,
    this.status,
    this.badge,
    this.backgroundColor,
    this.foregroundColor,
    this.onTap,
    this.semanticLabel,
  });

  /// Network image URL.
  final String? imageUrl;

  /// Local asset image path.
  final String? assetPath;

  /// Text initials (e.g. "AB") shown when no image is available.
  final String? initials;

  /// Fallback icon when no image or initials are available.
  final IconData fallbackIcon;

  /// The size of the avatar.
  final PPAvatarSize size;

  /// Optional online/offline status indicator.
  final PPAvatarStatus? status;

  /// Optional badge widget overlaid on the top-right corner.
  final Widget? badge;

  /// Custom background color. Falls back to primaryContainer.
  final Color? backgroundColor;

  /// Custom foreground color for initials / icon.
  final Color? foregroundColor;

  /// Called when the avatar is tapped.
  final VoidCallback? onTap;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  double get _diameter => switch (size) {
        PPAvatarSize.xs => AppDimensions.avatarXSmall,
        PPAvatarSize.sm => AppDimensions.avatarSmall,
        PPAvatarSize.md => AppDimensions.avatarMedium,
        PPAvatarSize.lg => AppDimensions.avatarLarge,
        PPAvatarSize.xl => AppDimensions.avatarXLarge,
        PPAvatarSize.hero => AppDimensions.avatarHero,
      };

  double get _fontSize => switch (size) {
        PPAvatarSize.xs => 10,
        PPAvatarSize.sm => 12,
        PPAvatarSize.md => 14,
        PPAvatarSize.lg => 20,
        PPAvatarSize.xl => 28,
        PPAvatarSize.hero => 40,
      };

  double get _iconSize => switch (size) {
        PPAvatarSize.xs => 14,
        PPAvatarSize.sm => AppDimensions.iconSmall,
        PPAvatarSize.md => 20,
        PPAvatarSize.lg => AppDimensions.iconMedium,
        PPAvatarSize.xl => AppDimensions.iconLarge,
        PPAvatarSize.hero => AppDimensions.iconXLarge,
      };

  double get _statusDotSize => switch (size) {
        PPAvatarSize.xs => 6,
        PPAvatarSize.sm => 8,
        PPAvatarSize.md => 10,
        PPAvatarSize.lg => 12,
        PPAvatarSize.xl => 14,
        PPAvatarSize.hero => 18,
      };

  Color _statusColor() => switch (status) {
        PPAvatarStatus.online => AppColors.scoreExcellent,
        PPAvatarStatus.offline => AppColors.onSurfaceVariant,
        PPAvatarStatus.away => AppColors.tertiary,
        PPAvatarStatus.busy => AppColors.error,
        null => Colors.transparent,
      };

  @override
  Widget build(BuildContext context) {
    final bgColor =
        backgroundColor ?? AppColors.primaryContainer;
    final fgColor =
        foregroundColor ?? AppColors.onPrimaryContainer;

    // Build the avatar content.
    Widget avatar;

    if (imageUrl != null) {
      avatar = CircleAvatar(
        radius: _diameter / 2,
        backgroundColor: bgColor,
        backgroundImage: NetworkImage(imageUrl!),
        onBackgroundImageError: (_, __) {},
      );
    } else if (assetPath != null) {
      avatar = CircleAvatar(
        radius: _diameter / 2,
        backgroundColor: bgColor,
        backgroundImage: AssetImage(assetPath!),
      );
    } else if (initials != null && initials!.isNotEmpty) {
      avatar = CircleAvatar(
        radius: _diameter / 2,
        backgroundColor: bgColor,
        child: Text(
          initials!.length > 2
              ? initials!.substring(0, 2).toUpperCase()
              : initials!.toUpperCase(),
          style: TextStyle(
            color: fgColor,
            fontSize: _fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    } else {
      avatar = CircleAvatar(
        radius: _diameter / 2,
        backgroundColor: bgColor,
        child: Icon(fallbackIcon, size: _iconSize, color: fgColor),
      );
    }

    // Wrap with tap handler.
    if (onTap != null) {
      avatar = GestureDetector(
        onTap: onTap,
        child: avatar,
      );
    }

    // Overlay status dot and/or badge.
    final hasOverlay = status != null || badge != null;

    if (hasOverlay) {
      avatar = Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          if (status != null)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: _statusDotSize,
                height: _statusDotSize,
                decoration: BoxDecoration(
                  color: _statusColor(),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 2,
                  ),
                ),
              ),
            ),
          if (badge != null)
            Positioned(
              top: -2,
              right: -2,
              child: badge!,
            ),
        ],
      );
    }

    if (semanticLabel != null) {
      avatar = Semantics(
        label: semanticLabel,
        image: imageUrl != null || assetPath != null,
        child: avatar,
      );
    }

    return SizedBox(
      width: _diameter,
      height: _diameter,
      child: avatar,
    );
  }
}
