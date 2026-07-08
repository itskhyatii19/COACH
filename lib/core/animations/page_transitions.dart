// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// The direction from which a [PPSlideTransition] enters the screen.
enum SlideDirection {
  /// Slides in from the left edge.
  left,

  /// Slides in from the right edge.
  right,

  /// Slides in from the top edge.
  up,

  /// Slides in from the bottom edge.
  down,
}

/// A custom page transition that fades the page in and out.
///
/// The fade animation runs over 300 ms using [Curves.easeInOutCubic].
/// When the platform requests reduced motion via
/// [MediaQueryData.disableAnimations], the transition duration is set to
/// [Duration.zero] so the page appears instantly.
///
/// ```dart
/// GoRoute(
///   path: '/settings',
///   pageBuilder: (context, state) => PPFadeTransition<void>(
///     key: state.pageKey,
///     child: const SettingsScreen(),
///   ),
/// )
/// ```
class PPFadeTransition<T> extends CustomTransitionPage<T> {
  /// Creates a fade page transition.
  ///
  /// [child] is the destination page widget.
  /// [key] is typically provided by GoRouter via `state.pageKey`.
  PPFadeTransition({
    required super.child,
    super.key,
  }) : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            if (MediaQuery.of(context).disableAnimations) {
              return child;
            }

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );

            return FadeTransition(
              opacity: curved,
              child: child,
            );
          },
        );
}

/// A custom page transition that scales and fades the page in.
///
/// The page scales from 0.8 to 1.0 while simultaneously fading in over
/// 300 ms using [Curves.easeInOutCubic]. When the platform requests reduced
/// motion via [MediaQueryData.disableAnimations], the transition duration is
/// set to [Duration.zero] so the page appears instantly.
///
/// ```dart
/// GoRoute(
///   path: '/profile',
///   pageBuilder: (context, state) => PPScaleTransition<void>(
///     key: state.pageKey,
///     child: const ProfileScreen(),
///   ),
/// )
/// ```
class PPScaleTransition<T> extends CustomTransitionPage<T> {
  /// Creates a scale-and-fade page transition.
  ///
  /// [child] is the destination page widget.
  /// [key] is typically provided by GoRouter via `state.pageKey`.
  PPScaleTransition({
    required super.child,
    super.key,
  }) : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            if (MediaQuery.of(context).disableAnimations) {
              return child;
            }

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );

            return FadeTransition(
              opacity: curved,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1).animate(curved),
                child: child,
              ),
            );
          },
        );
}

/// A custom page transition that slides the page in from a given direction.
///
/// By default the page slides in from the [SlideDirection.right]. The slide
/// animation runs over 300 ms using [Curves.easeInOutCubic]. When the
/// platform requests reduced motion via [MediaQueryData.disableAnimations],
/// the transition is skipped and the page appears instantly.
///
/// ```dart
/// GoRoute(
///   path: '/details',
///   pageBuilder: (context, state) => PPSlideTransition<void>(
///     key: state.pageKey,
///     direction: SlideDirection.up,
///     child: const DetailsScreen(),
///   ),
/// )
/// ```
class PPSlideTransition<T> extends CustomTransitionPage<T> {
  /// Creates a slide page transition.
  ///
  /// [child] is the destination page widget.
  /// [key] is typically provided by GoRouter via `state.pageKey`.
  /// [direction] controls which edge the page slides in from and defaults
  /// to [SlideDirection.right].
  PPSlideTransition({
    required super.child,
    SlideDirection direction = SlideDirection.right,
    super.key,
  }) : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            if (MediaQuery.of(context).disableAnimations) {
              return child;
            }

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );

            final begin = switch (direction) {
              SlideDirection.left => const Offset(-1, 0),
              SlideDirection.right => const Offset(1, 0),
              SlideDirection.up => const Offset(0, -1),
              SlideDirection.down => const Offset(0, 1),
            };

            return SlideTransition(
              position: Tween<Offset>(
                begin: begin,
                end: Offset.zero,
              ).animate(curved),
              child: child,
            );
          },
        );
}

/// A custom page transition that combines a horizontal slide with a fade,
/// similar to the Material shared-axis pattern.
///
/// This is ideal for tab switches and lateral navigation where content
/// feels like it is moving along a shared spatial axis. The incoming page
/// slides in from the right while fading in, and the outgoing page slides
/// out to the left while fading out. The animation runs over 300 ms using
/// [Curves.easeInOutCubic].
///
/// When the platform requests reduced motion via
/// [MediaQueryData.disableAnimations], the transition is skipped and the
/// page appears instantly.
///
/// ```dart
/// GoRoute(
///   path: '/explore',
///   pageBuilder: (context, state) => PPSharedAxisTransition<void>(
///     key: state.pageKey,
///     child: const ExploreScreen(),
///   ),
/// )
/// ```
class PPSharedAxisTransition<T> extends CustomTransitionPage<T> {
  /// Creates a shared-axis (slide + fade) page transition.
  ///
  /// [child] is the destination page widget.
  /// [key] is typically provided by GoRouter via `state.pageKey`.
  PPSharedAxisTransition({
    required super.child,
    super.key,
  }) : super(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            if (MediaQuery.of(context).disableAnimations) {
              return child;
            }

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            );

            // Incoming page: slide from a slight offset and fade in.
            final slideIn = Tween<Offset>(
              begin: const Offset(0.25, 0),
              end: Offset.zero,
            ).animate(curved);

            // Outgoing page: slide out to the opposite side and fade out.
            final slideOut = Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(-0.25, 0),
            ).animate(curved);

            return SlideTransition(
              position: slideOut,
              child: SlideTransition(
                position: slideIn,
                child: FadeTransition(
                  opacity: curved,
                  child: child,
                ),
              ),
            );
          },
        );
}
