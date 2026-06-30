// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The visual variant of a [PPCard].
enum PPCardVariant {
  /// Card with elevation shadow.
  elevated,

  /// Card with filled background, no shadow.
  filled,

  /// Card with an outline border.
  outlined,
}

/// A design-system card for PosePilot AI.
///
/// Provides consistent card styling across the application
/// with support for tap interactions and multiple variants.
///
/// Usage:
/// ```dart
/// PPCard(
///   variant: PPCardVariant.elevated,
///   onTap: () => navigateToDetail(),
///   child: ListTile(title: Text('Pose Name')),
/// )
/// ```
class PPCard extends StatelessWidget {
  /// Creates a PosePilot design-system card.
  const PPCard({
    required this.child,
    super.key,
    this.variant = PPCardVariant.elevated,
    this.onTap,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.borderRadius,
  });

  /// The card content.
  final Widget child;

  /// The visual variant.
  final PPCardVariant variant;

  /// Optional tap handler. Adds ripple effect when provided.
  final VoidCallback? onTap;

  /// Custom padding inside the card.
  final EdgeInsetsGeometry? padding;

  /// Custom margin outside the card.
  final EdgeInsetsGeometry? margin;

  /// Custom width constraint.
  final double? width;

  /// Custom height constraint.
  final double? height;

  /// Custom border radius override.
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveRadius = borderRadius ?? AppDimensions.borderRadiusMedium;

    final cardChild = padding != null
        ? Padding(padding: padding!, child: child)
        : child;

    final card = switch (variant) {
      PPCardVariant.elevated => Card(
        margin: margin ?? EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
        child: cardChild,
      ),
      PPCardVariant.filled => Card(
        elevation: 0,
        margin: margin ?? EdgeInsets.zero,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
        child: cardChild,
      ),
      PPCardVariant.outlined => Card(
        elevation: 0,
        margin: margin ?? EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: effectiveRadius,
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: cardChild,
      ),
    };

    final sized = (width != null || height != null)
        ? SizedBox(width: width, height: height, child: card)
        : card;

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: effectiveRadius as BorderRadius?,
        child: sized,
      );
    }

    return sized;
  }
}
