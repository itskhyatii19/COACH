// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

// ---------------------------------------------------------------------------
// Shimmer animation
// ---------------------------------------------------------------------------

/// A shimmer overlay that sweeps a highlight gradient across its child.
///
/// Respects reduced-motion accessibility settings — when the user
/// has enabled "Reduce motion", the shimmer animation is disabled
/// and a static highlight is shown instead.
class _ShimmerEffect extends StatefulWidget {
  const _ShimmerEffect({required this.child});

  final Widget child;

  @override
  State<_ShimmerEffect> createState() => _ShimmerEffectState();
}

class _ShimmerEffectState extends State<_ShimmerEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    unawaited(_controller.repeat());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

    if (reducedMotion) {
      // Static highlight — no animation.
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            final dx = _controller.value * 2 - 0.5;
            return LinearGradient(
              colors: const [
                AppColors.surfaceContainerHigh,
                AppColors.surfaceContainerLowest,
                AppColors.surfaceContainerHigh,
              ],
              stops: [
                (dx - 0.3).clamp(0.0, 1.0),
                dx.clamp(0.0, 1.0),
                (dx + 0.3).clamp(0.0, 1.0),
              ],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------------------
// Skeleton shapes
// ---------------------------------------------------------------------------

/// A Material 3 skeleton / placeholder widget for PosePilot AI.
///
/// Provides factory constructors for common skeleton shapes: text
/// lines, cards, avatars, list items, grids, and circles. Each
/// variant renders a shimmer-animated placeholder that respects
/// reduced-motion accessibility settings.
///
/// Usage:
/// ```dart
/// // Single text line skeleton.
/// PPSkeleton.text(width: 200)
///
/// // Card skeleton.
/// PPSkeleton.card()
///
/// // List of item skeletons.
/// Column(children: List.generate(5, (_) => PPSkeleton.listItem()))
/// ```
class PPSkeleton extends StatelessWidget {
  /// Creates a rectangular skeleton with custom dimensions.
  const PPSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
  });

  /// Creates a text-line skeleton.
  const PPSkeleton.text({
    super.key,
    this.width = double.infinity,
    double textHeight = 14,
    BorderRadiusGeometry? radius,
  }) : height = textHeight,
       borderRadius = radius ?? AppDimensions.borderRadiusSmall,
       shape = BoxShape.rectangle;

  /// Creates a circular avatar skeleton.
  const PPSkeleton.avatar({
    super.key,
    double size = AppDimensions.avatarMedium,
  }) : width = size,
       height = size,
       borderRadius = null,
       shape = BoxShape.circle;

  /// Creates a circular skeleton.
  const PPSkeleton.circle({
    super.key,
    double size = 48,
  }) : width = size,
       height = size,
       borderRadius = null,
       shape = BoxShape.circle;

  /// The width of the skeleton. `null` fills available space.
  final double? width;

  /// The height of the skeleton.
  final double height;

  /// Border radius for rectangular skeletons.
  final BorderRadiusGeometry? borderRadius;

  /// The shape of the skeleton.
  final BoxShape shape;

  /// Creates a card skeleton with title and subtitle placeholders.
  static Widget card({
    Key? key,
    double? width,
    double height = 160,
  }) {
    return _ShimmerEffect(
      child: Container(
        key: key,
        width: width,
        height: height,
        decoration: const BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: AppDimensions.borderRadiusLarge,
        ),
      ),
    );
  }

  /// Creates a list-item skeleton with avatar, title, and subtitle.
  static Widget listItem({Key? key}) {
    return Padding(
      key: key,
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.spacing8,
      ),
      child: _ShimmerEffect(
        child: Row(
          children: [
            // Avatar.
            Container(
              width: AppDimensions.avatarMedium,
              height: AppDimensions.avatarMedium,
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppDimensions.spacing12),
            // Text lines.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: AppDimensions.borderRadiusSmall,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  Container(
                    height: 12,
                    width: 160,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: AppDimensions.borderRadiusSmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Creates a grid of card skeletons.
  static Widget grid({
    Key? key,
    int crossAxisCount = 2,
    int itemCount = 4,
    double childAspectRatio = 1,
    double spacing = AppDimensions.spacing12,
  }) {
    return GridView.builder(
      key: key,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
      ),
      itemCount: itemCount,
      itemBuilder: (_, __) => _ShimmerEffect(
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: AppDimensions.borderRadiusMedium,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _ShimmerEffect(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: shape == BoxShape.rectangle ? borderRadius : null,
          shape: shape,
        ),
      ),
    );
  }
}
