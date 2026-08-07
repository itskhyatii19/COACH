// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// The visual type of a chip in [PPChipGroup].
enum PPChipType {
  /// A filter chip with a checkmark when selected.
  filter,

  /// An input chip that represents discrete user input (e.g. tags).
  input,

  /// A suggestion chip for quick-reply or quick-action surfaces.
  suggestion,

  /// A choice chip for single selection from a set.
  choice,
}

/// A data model for a single chip in [PPChipGroup].
class PPChipItem<T> {
  /// Creates a chip item.
  const PPChipItem({
    required this.value,
    required this.label,
    this.icon,
    this.avatar,
    this.enabled = true,
  });

  /// The typed value this chip represents.
  final T value;

  /// The display label text.
  final String label;

  /// Optional leading icon.
  final IconData? icon;

  /// Optional leading avatar widget (overrides [icon]).
  final Widget? avatar;

  /// Whether this chip is selectable.
  final bool enabled;
}

/// A Material 3 chip group for PosePilot AI.
///
/// Renders a [Wrap] of chips from the provided [items]. Supports
/// filter, input, suggestion, and choice chip types with single or
/// multi-select behavior.
///
/// Usage:
/// ```dart
/// PPChipGroup<String>(
///   type: PPChipType.filter,
///   items: [
///     PPChipItem(value: 'upper', label: 'Upper Body', icon: Icons.accessibility),
///     PPChipItem(value: 'lower', label: 'Lower Body'),
///     PPChipItem(value: 'full', label: 'Full Body'),
///   ],
///   selected: selectedFilters,
///   onSelectionChanged: (v) => setState(() => selectedFilters = v),
/// )
/// ```
class PPChipGroup<T> extends StatelessWidget {
  /// Creates a PosePilot chip group.
  const PPChipGroup({
    required this.items,
    required this.selected,
    super.key,
    this.type = PPChipType.filter,
    this.onSelectionChanged,
    this.onDeleted,
    this.spacing = AppDimensions.spacing8,
    this.runSpacing = AppDimensions.spacing8,
    this.enabled = true,
    this.semanticLabel,
  });

  /// The list of chip items.
  final List<PPChipItem<T>> items;

  /// Currently selected values.
  final Set<T> selected;

  /// Chip visual type.
  final PPChipType type;

  /// Called when the selection set changes.
  final ValueChanged<Set<T>>? onSelectionChanged;

  /// Called when a chip's delete icon is pressed (input chips only).
  final ValueChanged<T>? onDeleted;

  /// Horizontal spacing between chips.
  final double spacing;

  /// Vertical spacing between chip rows.
  final double runSpacing;

  /// Whether the entire group is interactive.
  final bool enabled;

  /// Accessibility label for the group.
  final String? semanticLabel;

  void _handleSelected(T value, bool isSelected) {
    final updated = Set<T>.of(selected);
    if (type == PPChipType.choice) {
      // Single select for choice chips.
      updated
        ..clear()
        ..add(value);
    } else {
      if (isSelected) {
        updated.add(value);
      } else {
        updated.remove(value);
      }
    }
    onSelectionChanged?.call(updated);
  }

  Widget _buildChip(BuildContext context, PPChipItem<T> item) {
    final isSelected = selected.contains(item.value);
    final isItemEnabled = enabled && item.enabled;
    final leading = item.avatar ??
        (item.icon != null ? Icon(item.icon, size: 18) : null);

    return switch (type) {
      PPChipType.filter => FilterChip(
          label: Text(item.label),
          selected: isSelected,
          onSelected: isItemEnabled
              ? (v) => _handleSelected(item.value, v)
              : null,
          avatar: !isSelected ? leading : null,
          showCheckmark: true,
        ),
      PPChipType.input => InputChip(
          label: Text(item.label),
          selected: isSelected,
          onSelected: isItemEnabled
              ? (v) => _handleSelected(item.value, v)
              : null,
          avatar: leading,
          onDeleted: isItemEnabled && onDeleted != null
              ? () => onDeleted!(item.value)
              : null,
        ),
      PPChipType.suggestion => ActionChip(
          label: Text(item.label),
          avatar: leading,
          onPressed: isItemEnabled
              ? () => _handleSelected(item.value, !isSelected)
              : null,
        ),
      PPChipType.choice => ChoiceChip(
          label: Text(item.label),
          selected: isSelected,
          onSelected: isItemEnabled
              ? (v) => _handleSelected(item.value, v)
              : null,
          avatar: !isSelected ? leading : null,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    Widget group = Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: Wrap(
        spacing: spacing,
        runSpacing: runSpacing,
        children: items
            .map((item) => _buildChip(context, item))
            .toList(),
      ),
    );

    if (semanticLabel != null) {
      group = Semantics(
        label: semanticLabel,
        child: group,
      );
    }

    return group;
  }
}
