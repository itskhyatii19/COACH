// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:async';
import 'dart:math' show pi, sin;

import 'package:flutter/material.dart';

/// A press-interaction widget that scales its child down on tap and
/// back up on release, providing tactile micro-feedback.
///
/// Wraps [child] with a scale animation that shrinks to 0.95 on press
/// and returns to 1.0 on release. The animation duration is 100 ms.
///
/// When `MediaQuery.disableAnimations` is `true`, the scale transition
/// is skipped and [onTap] fires immediately without any visual effect.
///
/// {@tool snippet}
/// ```dart
/// PPPressAnimation(
///   onTap: () => print('tapped'),
///   child: Container(
///     padding: EdgeInsets.all(16),
///     child: Text('Press me'),
///   ),
/// )
/// ```
/// {@end-tool}
class PPPressAnimation extends StatefulWidget {
  /// Creates a press-animation wrapper.
  ///
  /// The [child] parameter must not be null.
  const PPPressAnimation({
    required this.child,
    super.key,
    this.onTap,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// Called when the user completes a tap gesture.
  ///
  /// If null, the press animation still plays but no action is taken.
  final VoidCallback? onTap;

  @override
  State<PPPressAnimation> createState() => _PPPressAnimationState();
}

class _PPPressAnimationState extends State<PPPressAnimation> {
  bool _isPressed = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.of(context).disableAnimations;
  }

  void _handleTapDown(TapDownDetails details) {
    if (!_reduceMotion) {
      setState(() => _isPressed = true);
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (!_reduceMotion) {
      setState(() => _isPressed = false);
    }
    widget.onTap?.call();
  }

  void _handleTapCancel() {
    if (!_reduceMotion) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration:
            _reduceMotion ? Duration.zero : const Duration(milliseconds: 100),
        child: widget.child,
      ),
    );
  }
}

/// A bounce-in animation widget that scales its child from 0.0 to 1.0
/// using an [Curves.elasticOut] curve when first built.
///
/// The animation has a total duration of 600 ms and may be delayed by
/// an optional [delay] duration before starting.
///
/// When `MediaQuery.disableAnimations` is `true`, the child is rendered
/// at full scale immediately without any animation.
///
/// {@tool snippet}
/// ```dart
/// PPBounceIn(
///   delay: Duration(milliseconds: 200),
///   child: Icon(Icons.check_circle, size: 48),
/// )
/// ```
/// {@end-tool}
class PPBounceIn extends StatefulWidget {
  /// Creates a bounce-in animation wrapper.
  ///
  /// The [child] parameter must not be null.
  const PPBounceIn({
    required this.child,
    super.key,
    this.delay,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// An optional delay before the bounce-in animation starts.
  ///
  /// If null, the animation starts immediately when the widget is built.
  final Duration? delay;

  @override
  State<PPBounceIn> createState() => _PPBounceInState();
}

class _PPBounceInState extends State<PPBounceIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shouldReduceMotion = MediaQuery.of(context).disableAnimations;
    if (shouldReduceMotion != _reduceMotion) {
      _reduceMotion = shouldReduceMotion;
      if (_reduceMotion) {
        // Jump to the end immediately when reduced motion is enabled.
        _controller.value = 1.0;
      } else if (!_controller.isCompleted) {
        _startAnimation();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    if (_reduceMotion) {
      _controller.value = 1.0;
      return;
    }

    final delay = widget.delay;
    if (delay != null && delay > Duration.zero) {
      unawaited(Future<void>.delayed(delay, () {
        if (mounted) {
          unawaited(_controller.forward());
        }
      },),);
    } else {
      unawaited(_controller.forward());
    }
  }

  @override
  Widget build(BuildContext context) {
    // Start animation on first build after dependencies are resolved.
    if (_controller.status == AnimationStatus.dismissed) {
      _startAnimation();
    }

    if (_reduceMotion) {
      return widget.child;
    }

    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.child,
    );
  }
}

/// A fade-in animation widget that transitions its child from fully
/// transparent to fully opaque over 300 ms.
///
/// Optionally combines a slide transition with the fade using
/// [slideOffset]. The slide offset is specified in pixels and
/// represents the starting position relative to the child's final
/// resting position.
///
/// When `MediaQuery.disableAnimations` is `true`, the child is rendered
/// at full opacity (and in its final position) immediately.
///
/// {@tool snippet}
/// ```dart
/// PPFadeIn(
///   delay: Duration(milliseconds: 100),
///   slideOffset: Offset(0, 20), // Slide up from 20px below
///   child: Text('Hello, PosePilot!'),
/// )
/// ```
/// {@end-tool}
class PPFadeIn extends StatefulWidget {
  /// Creates a fade-in animation wrapper.
  ///
  /// The [child] parameter must not be null.
  const PPFadeIn({
    required this.child,
    super.key,
    this.delay,
    this.slideOffset,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// An optional delay before the fade-in animation starts.
  ///
  /// If null, the animation starts immediately when the widget is built.
  final Duration? delay;

  /// An optional starting offset for a combined slide + fade animation.
  ///
  /// The offset is in logical pixels. For example, `Offset(0, 20)` will
  /// cause the child to slide up from 20 pixels below its final position
  /// while fading in.
  ///
  /// If null, only a fade animation is applied.
  final Offset? slideOffset;

  @override
  State<PPFadeIn> createState() => _PPFadeInState();
}

class _PPFadeInState extends State<PPFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacityAnimation;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _opacityAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shouldReduceMotion = MediaQuery.of(context).disableAnimations;
    if (shouldReduceMotion != _reduceMotion) {
      _reduceMotion = shouldReduceMotion;
      if (_reduceMotion) {
        _controller.value = 1.0;
      } else if (!_controller.isCompleted) {
        _startAnimation();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    if (_reduceMotion) {
      _controller.value = 1.0;
      return;
    }

    final delay = widget.delay;
    if (delay != null && delay > Duration.zero) {
      unawaited(Future<void>.delayed(delay, () {
        if (mounted) {
          unawaited(_controller.forward());
        }
      },),);
    } else {
      unawaited(_controller.forward());
    }
  }

  @override
  Widget build(BuildContext context) {
    // Start animation on first build after dependencies are resolved.
    if (_controller.status == AnimationStatus.dismissed) {
      _startAnimation();
    }

    if (_reduceMotion) {
      return widget.child;
    }

    Widget animatedChild = FadeTransition(
      opacity: _opacityAnimation,
      child: widget.child,
    );

    final offset = widget.slideOffset;
    if (offset != null) {
      animatedChild = AnimatedBuilder(
        animation: _opacityAnimation,
        builder: (context, child) {
          final progress = _opacityAnimation.value;
          return Transform.translate(
            offset: Offset(
              offset.dx * (1.0 - progress),
              offset.dy * (1.0 - progress),
            ),
            child: child,
          );
        },
        child: animatedChild,
      );
    }

    return animatedChild;
  }
}

/// A continuous pulse animation that oscillates the child's opacity
/// between 0.4 and 1.0 over 1500 ms, repeating indefinitely.
///
/// This is useful for indicating a loading or waiting state.
///
/// When `MediaQuery.disableAnimations` is `true`, the child is rendered
/// at full opacity without any pulsing.
///
/// {@tool snippet}
/// ```dart
/// PPPulse(
///   child: Icon(Icons.favorite, color: Colors.red),
/// )
/// ```
/// {@end-tool}
class PPPulse extends StatefulWidget {
  /// Creates a pulse animation wrapper.
  ///
  /// The [child] parameter must not be null.
  const PPPulse({
    required this.child,
    super.key,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  @override
  State<PPPulse> createState() => _PPPulseState();
}

class _PPPulseState extends State<PPPulse> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacityAnimation;
  bool _reduceMotion = false;

  /// The minimum opacity during the pulse cycle.
  static const double _minOpacity = 0.4;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _opacityAnimation = Tween<double>(
      begin: 1,
      end: _minOpacity,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ),);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shouldReduceMotion = MediaQuery.of(context).disableAnimations;
    if (shouldReduceMotion != _reduceMotion) {
      _reduceMotion = shouldReduceMotion;
      if (_reduceMotion) {
        _controller
          ..stop()
          ..value = 0; // Full opacity (begin = 1.0).
      } else {
        unawaited(_controller.repeat(reverse: true));
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Start repeating on first build if motion is allowed.
    if (!_reduceMotion && !_controller.isAnimating) {
      unawaited(_controller.repeat(reverse: true));
    }

    if (_reduceMotion) {
      return widget.child;
    }

    return FadeTransition(
      opacity: _opacityAnimation,
      child: widget.child,
    );
  }
}

/// A horizontal shake animation used for error feedback.
///
/// The child shakes side-to-side three times over 400 ms when [trigger]
/// is set to `true`. The shake uses a sine-based offset for a natural
/// oscillation feel.
///
/// Set [trigger] to `true` to play the animation once. After the
/// animation completes, you should reset [trigger] to `false` in your
/// state so it can be triggered again.
///
/// When `MediaQuery.disableAnimations` is `true`, no shake animation
/// plays and the child remains in its resting position.
///
/// {@tool snippet}
/// ```dart
/// PPShake(
///   trigger: _hasError,
///   child: TextField(
///     decoration: InputDecoration(labelText: 'Email'),
///   ),
/// )
/// ```
/// {@end-tool}
class PPShake extends StatefulWidget {
  /// Creates a shake animation wrapper.
  ///
  /// The [child] parameter must not be null.
  const PPShake({
    required this.child,
    super.key,
    this.trigger = false,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// When set to `true`, triggers a single shake animation.
  ///
  /// After the animation completes, reset this to `false` so the
  /// shake can be triggered again on the next error.
  final bool trigger;

  @override
  State<PPShake> createState() => _PPShakeState();
}

class _PPShakeState extends State<PPShake> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _reduceMotion = false;

  /// The number of full shake oscillations.
  static const int _shakeCount = 3;

  /// The maximum horizontal displacement in logical pixels.
  static const double _shakeOffset = 6;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.of(context).disableAnimations;
  }

  @override
  void didUpdateWidget(PPShake oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Trigger the shake when the trigger transitions from false to true.
    if (widget.trigger && !oldWidget.trigger && !_reduceMotion) {
      unawaited(_controller.forward(from: 0));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Computes the horizontal offset using a sine function to create
  /// a natural oscillation that completes [_shakeCount] full cycles.
  double _computeOffset(double progress) {
    return sin(progress * _shakeCount * 2 * pi) *
        _shakeOffset *
        (1.0 - progress);
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset = _computeOffset(_controller.value);
        return Transform.translate(
          offset: Offset(offset, 0),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
