// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

/// A data model for a single segment in [PPSegmentedButton].
class PPSegment<T> {
  /// Creates a segment.
  const PPSegment({
    required this.value,
    required this.label,
    this.icon,
    this.enabled = true,
  });

  /// The typed value this segment represents.
  final T value;

  /// The display label text.
  final String label;

  /// Optional icon shown before the label.
  final IconData? icon;

  /// Whether this segment is selectable.
  final bool enabled;
}

/// A Material 3 segmented button for PosePilot AI.
///
/// Supports both single-select and multi-select modes. Each segment
/// can have an optional icon, and the widget integrates with the
/// Material 3 [SegmentedButton] for consistent theming.
///
/// Usage:
/// ```dart
/// PPSegmentedButton<String>(
///   segments: [
///     PPSegment(value: 'day', label: 'Day'),
///     PPSegment(value: 'week', label: 'Week'),
///     PPSegment(value: 'month', label: 'Month'),
///   ],
///   selected: {selectedPeriod},
///   onSelectionChanged: (v) => setState(() => selectedPeriod = v.first),
/// )
/// ```
class PPSegmentedButton<T> extends StatelessWidget {
  /// Creates a PosePilot segmented button.
  const PPSegmentedButton({
    required this.segments,
    required this.selected,
    super.key,
    this.onSelectionChanged,
    this.multiSelectionEnabled = false,
    this.showSelectedIcon = true,
    this.enabled = true,
    this.semanticLabel,
  }) : assert(
          segments.length >= 2,
          'SegmentedButton requires at least 2 segments',
        );

  /// The list of segments. Must have at least 2 entries.
  final List<PPSegment<T>> segments;

  /// The currently selected values. For single-select, this should
  /// contain exactly one value.
  final Set<T> selected;

  /// Called when the selection changes.
  final ValueChanged<Set<T>>? onSelectionChanged;

  /// Whether multiple segments can be selected simultaneously.
  final bool multiSelectionEnabled;

  /// Whether to show a check icon on selected segments.
  final bool showSelectedIcon;

  /// Whether the segmented button is interactive.
  final bool enabled;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    Widget button = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: SegmentedButton<T>(
        segments: segments.map((segment) {
          return ButtonSegment<T>(
            value: segment.value,
            label: Text(segment.label),
            icon: segment.icon != null ? Icon(segment.icon) : null,
            enabled: segment.enabled,
          );
        }).toList(),
        selected: selected,
        onSelectionChanged: enabled ? onSelectionChanged : null,
        multiSelectionEnabled: multiSelectionEnabled,
        showSelectedIcon: showSelectedIcon,
      ),
    );

    if (semanticLabel != null) {
      button = Semantics(
        label: semanticLabel,
        child: button,
      );
    }

    return button;
  }
}
