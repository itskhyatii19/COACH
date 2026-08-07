// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A comprehensive Material 3 text field for PosePilot AI.
///
/// Wraps [TextFormField] with design-system defaults, accessibility
/// support, and convenience features such as an auto-showing clear
/// button.
///
/// Usage:
/// ```dart
/// PPTextField(
///   label: 'Email',
///   hint: 'you@example.com',
///   prefixIcon: Icons.email_outlined,
///   validator: Validators.email,
///   keyboardType: TextInputType.emailAddress,
/// )
/// ```
class PPTextField extends StatefulWidget {
  /// Creates a PosePilot design-system text field.
  const PPTextField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixText,
    this.suffixText,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.inputFormatters,
    this.keyboardType,
    this.textInputAction,
    this.maxLength,
    this.maxLines = 1,
    this.minLines,
    this.autofocus = false,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.showClearButton = false,
    this.textCapitalization = TextCapitalization.none,
    this.semanticLabel,
    this.autofillHints,
  });

  /// Floating label text above the field.
  final String? label;

  /// Hint text shown when the field is empty.
  final String? hint;

  /// Persistent helper text below the field.
  final String? helperText;

  /// Error text below the field — overrides [helperText] when non-null.
  final String? errorText;

  /// Inline prefix text (e.g. '+91').
  final String? prefixText;

  /// Inline suffix text (e.g. 'kg').
  final String? suffixText;

  /// Leading icon inside the field.
  final IconData? prefixIcon;

  /// Trailing widget (e.g. icon button). When [showClearButton] is true
  /// and text is non-empty, the clear button takes precedence.
  final Widget? suffixIcon;

  /// External text editing controller.
  final TextEditingController? controller;

  /// External focus node.
  final FocusNode? focusNode;

  /// Form validation callback.
  final FormFieldValidator<String>? validator;

  /// Called on every text change.
  final ValueChanged<String>? onChanged;

  /// Called when the user submits (e.g. presses done/enter).
  final ValueChanged<String>? onSubmitted;

  /// Called when the field is tapped.
  final VoidCallback? onTap;

  /// Input formatters applied to the field.
  final List<TextInputFormatter>? inputFormatters;

  /// The keyboard type for the field.
  final TextInputType? keyboardType;

  /// The text input action button (e.g. next, done, search).
  final TextInputAction? textInputAction;

  /// Maximum character count. Shows a counter when set.
  final int? maxLength;

  /// Maximum number of visible lines. Set to `null` for unlimited.
  final int? maxLines;

  /// Minimum number of visible lines for multiline fields.
  final int? minLines;

  /// Whether the field auto-focuses on mount.
  final bool autofocus;

  /// Whether the text is obscured (password entry).
  final bool obscureText;

  /// Whether the field is read-only (selectable but not editable).
  final bool readOnly;

  /// Whether the field is enabled.
  final bool enabled;

  /// Whether to show a clear button when the field has text.
  final bool showClearButton;

  /// Text capitalization behavior.
  final TextCapitalization textCapitalization;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  /// Autofill hints for platform autofill services.
  final Iterable<String>? autofillHints;

  @override
  State<PPTextField> createState() => _PPTextFieldState();
}

class _PPTextFieldState extends State<PPTextField> {
  late TextEditingController _controller;
  bool _isInternalController = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController();
      _isInternalController = true;
    }
    _controller.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant PPTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_onTextChanged);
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
      _controller.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    if (_isInternalController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    // Trigger rebuild for clear button visibility.
    if (widget.showClearButton) {
      setState(() {});
    }
  }

  Widget? _buildSuffixIcon() {
    if (widget.showClearButton && _controller.text.isNotEmpty) {
      return IconButton(
        icon: const Icon(Icons.clear, size: AppDimensions.iconSmall),
        onPressed: () {
          _controller.clear();
          widget.onChanged?.call('');
        },
        tooltip: 'Clear text',
      );
    }
    return widget.suffixIcon;
  }

  @override
  Widget build(BuildContext context) {
    Widget field = Opacity(
      opacity: widget.enabled ? 1.0 : 0.5,
      child: TextFormField(
        controller: _controller,
        focusNode: widget.focusNode,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          helperText: widget.helperText,
          helperMaxLines: 2,
          errorText: widget.errorText,
          errorMaxLines: 2,
          prefixText: widget.prefixText,
          suffixText: widget.suffixText,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon)
              : null,
          suffixIcon: _buildSuffixIcon(),
          counterText: widget.maxLength != null ? null : '',
        ),
        validator: widget.validator,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        maxLength: widget.maxLength,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        autofocus: widget.autofocus,
        obscureText: widget.obscureText,
        readOnly: widget.readOnly,
        enabled: widget.enabled,
        textCapitalization: widget.textCapitalization,
        autofillHints: widget.autofillHints,
      ),
    );

    if (widget.semanticLabel != null) {
      field = Semantics(
        label: widget.semanticLabel,
        textField: true,
        child: field,
      );
    }

    return field;
  }
}
