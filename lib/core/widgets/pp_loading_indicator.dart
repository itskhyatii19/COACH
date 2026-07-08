// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The visual style of a [PPLoadingIndicator].
enum PPLoadingStyle {
  /// Standard circular spinner.
  spinner,

  /// Pulsing dots animation.
  dots,

  /// Full-screen overlay with spinner.
  overlay,
}

/// A design-system loading indicator for PosePilot AI.
///
/// Provides consistent loading states across the app.
///
/// Usage:
/// ```dart
/// if (isLoading)
///   const PPLoadingIndicator()
/// else
///   content,
/// ```
class PPLoadingIndicator extends StatelessWidget {
  /// Creates a PosePilot loading indicator.
  const PPLoadingIndicator({
    super.key,
    this.style = PPLoadingStyle.spinner,
    this.size = 40.0,
    this.color,
    this.message,
  });

  /// The loading animation style.
  final PPLoadingStyle style;

  /// The size of the indicator.
  final double size;

  /// Custom color override.
  final Color? color;

  /// Optional message displayed below the indicator.
  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor = color ?? theme.colorScheme.primary;

    return switch (style) {
      PPLoadingStyle.spinner => _buildSpinner(theme, effectiveColor),
      PPLoadingStyle.dots => _buildDots(theme, effectiveColor),
      PPLoadingStyle.overlay => _buildOverlay(theme, effectiveColor),
    };
  }

  Widget _buildSpinner(ThemeData theme, Color effectiveColor) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: effectiveColor,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              message!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDots(ThemeData theme, Color effectiveColor) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PulsingDots(color: effectiveColor, size: size / 4),
          if (message != null) ...[
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              message!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOverlay(ThemeData theme, Color effectiveColor) {
    return ColoredBox(
      color: theme.colorScheme.scrim.withValues(alpha: 0.3),
      child: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.spacing24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: size,
                  height: size,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: effectiveColor,
                  ),
                ),
                if (message != null) ...[
                  const SizedBox(height: AppDimensions.spacing16),
                  Text(
                    message!,
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Animated pulsing dots indicator.
class _PulsingDots extends StatefulWidget {
  const _PulsingDots({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final t = ((_controller.value - delay) % 1.0).clamp(0.0, 1.0);
            final scale = 0.5 + 0.5 * (1 - (2 * t - 1).abs());
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.size * 0.3),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
