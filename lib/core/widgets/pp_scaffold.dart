// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A standardized scaffold for PosePilot AI screens.
///
/// Provides consistent app bar, padding, safe area handling,
/// and loading overlay behavior across all screens.
///
/// Usage:
/// ```dart
/// PPScaffold(
///   title: 'Coaching Session',
///   isLoading: state.isLoading,
///   body: CoachingContent(),
///   floatingActionButton: CaptureButton(),
/// )
/// ```
class PPScaffold extends StatelessWidget {
  /// Creates a PosePilot scaffold.
  const PPScaffold({
    required this.body,
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.backgroundColor,
    this.applyPadding = true,
    this.applySafeArea = true,
    this.showAppBar = true,
    this.centerTitle = true,
    this.resizeToAvoidBottomInset = true,
    this.extendBodyBehindAppBar = false,
    this.appBarElevation,
  });

  /// The main content of the screen.
  final Widget body;

  /// App bar title string.
  final String? title;

  /// Custom title widget (overrides [title]).
  final Widget? titleWidget;

  /// App bar action buttons.
  final List<Widget>? actions;

  /// App bar leading widget.
  final Widget? leading;

  /// Floating action button.
  final Widget? floatingActionButton;

  /// Bottom navigation bar.
  final Widget? bottomNavigationBar;

  /// Persistent bottom sheet.
  final Widget? bottomSheet;

  /// Background color override.
  final Color? backgroundColor;

  /// Whether to apply horizontal screen padding.
  final bool applyPadding;

  /// Whether to wrap the body in a [SafeArea].
  final bool applySafeArea;

  /// Whether to show the app bar.
  final bool showAppBar;

  /// Whether to center the title.
  final bool centerTitle;

  /// Whether the body resizes when the keyboard appears.
  final bool resizeToAvoidBottomInset;

  /// Whether the body extends behind the app bar.
  final bool extendBodyBehindAppBar;

  /// Custom app bar elevation.
  final double? appBarElevation;

  @override
  Widget build(BuildContext context) {
    Widget content = body;

    if (applyPadding) {
      content = Padding(
        padding: AppDimensions.screenPadding,
        child: content,
      );
    }

    if (applySafeArea) {
      content = SafeArea(
        top: !showAppBar,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      appBar: showAppBar
          ? AppBar(
              title: titleWidget ?? (title != null ? Text(title!) : null),
              centerTitle: centerTitle,
              leading: leading,
              actions: actions,
              elevation: appBarElevation,
            )
          : null,
      body: content,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      bottomSheet: bottomSheet,
    );
  }
}
