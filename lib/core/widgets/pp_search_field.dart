// Copyright 2024 PosePilot AI. All rights reserved.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A search-specific text field with built-in debounce, clear button,
/// and optional loading indicator.
///
/// Debounces user input by [debounceDuration] before invoking [onSearch],
/// reducing unnecessary network calls during fast typing.
///
/// Usage:
/// ```dart
/// PPSearchField(
///   onSearch: (query) => ref.read(searchProvider.notifier).search(query),
///   isLoading: searchState.isLoading,
///   hint: 'Search poses...',
/// )
/// ```
class PPSearchField extends StatefulWidget {
  /// Creates a PosePilot search field with debounce.
  const PPSearchField({
    required this.onSearch,
    super.key,
    this.debounceDuration = const Duration(milliseconds: 300),
    this.hint = 'Search...',
    this.controller,
    this.focusNode,
    this.isLoading = false,
    this.enabled = true,
    this.semanticLabel = 'Search',
    this.onClear,
  });

  /// Called after the debounce timer with the current query text.
  final ValueChanged<String> onSearch;

  /// Duration to wait after the last keystroke before calling [onSearch].
  final Duration debounceDuration;

  /// Hint text shown when the field is empty.
  final String hint;

  /// External text editing controller.
  final TextEditingController? controller;

  /// External focus node.
  final FocusNode? focusNode;

  /// Whether a search is currently in progress. Shows a loading
  /// indicator as the suffix icon when `true`.
  final bool isLoading;

  /// Whether the field is enabled.
  final bool enabled;

  /// Accessibility label for screen readers.
  final String semanticLabel;

  /// Called when the clear button is pressed. If `null`, the field
  /// is simply cleared and [onSearch] is called with an empty string.
  final VoidCallback? onClear;

  @override
  State<PPSearchField> createState() => _PPSearchFieldState();
}

class _PPSearchFieldState extends State<PPSearchField> {
  late TextEditingController _controller;
  bool _isInternalController = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController();
      _isInternalController = true;
    }
    _controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant PPSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _controller.removeListener(_onControllerChanged);
      if (_isInternalController) {
        _controller.dispose();
      }
      if (widget.controller != null) {
        _controller = widget.controller!;
        _isInternalController = false;
      } else {
        _controller = TextEditingController();
        _isInternalController = true;
      }
      _controller.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.removeListener(_onControllerChanged);
    if (_isInternalController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onControllerChanged() {
    setState(() {});
  }

  void _onChanged(String value) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(widget.debounceDuration, () {
      widget.onSearch(value);
    });
  }

  void _onClear() {
    _debounceTimer?.cancel();
    _controller.clear();
    if (widget.onClear != null) {
      widget.onClear!();
    } else {
      widget.onSearch('');
    }
  }

  Widget? _buildSuffixIcon() {
    if (widget.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(AppDimensions.spacing12),
        child: SizedBox(
          width: AppDimensions.iconSmall,
          height: AppDimensions.iconSmall,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    if (_controller.text.isNotEmpty) {
      return IconButton(
        icon: const Icon(Icons.clear, size: AppDimensions.iconSmall),
        onPressed: _onClear,
        tooltip: 'Clear search',
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      textField: true,
      child: TextField(
        controller: _controller,
        focusNode: widget.focusNode,
        enabled: widget.enabled,
        onChanged: _onChanged,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: widget.hint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _buildSuffixIcon(),
        ),
      ),
    );
  }
}
