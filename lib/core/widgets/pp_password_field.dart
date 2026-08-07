// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// A password field with visibility toggle and optional strength indicator.
///
/// Provides a toggle button to show/hide the password, and an optional
/// strength indicator bar that evaluates password complexity in real time.
///
/// Usage:
/// ```dart
/// PPPasswordField(
///   controller: _passwordController,
///   showStrengthIndicator: true,
///   validator: Validators.password,
/// )
/// ```
class PPPasswordField extends StatefulWidget {
  /// Creates a PosePilot password field.
  const PPPasswordField({
    super.key,
    this.label = 'Password',
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.focusNode,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    this.showStrengthIndicator = false,
    this.enabled = true,
    this.autofillHints,
    this.semanticLabel,
  });

  /// Floating label. Defaults to `'Password'`.
  final String? label;

  /// Hint text shown when the field is empty.
  final String? hint;

  /// Helper text below the field.
  final String? helperText;

  /// Error text below the field.
  final String? errorText;

  /// External text editing controller.
  final TextEditingController? controller;

  /// External focus node.
  final FocusNode? focusNode;

  /// Form validation callback.
  final FormFieldValidator<String>? validator;

  /// Called on every text change.
  final ValueChanged<String>? onChanged;

  /// Called when the user submits.
  final ValueChanged<String>? onSubmitted;

  /// The text input action button.
  final TextInputAction? textInputAction;

  /// Whether to display a password strength indicator below the field.
  final bool showStrengthIndicator;

  /// Whether the field is enabled.
  final bool enabled;

  /// Autofill hints for platform autofill services.
  final Iterable<String>? autofillHints;

  /// Accessibility label for screen readers.
  final String? semanticLabel;

  @override
  State<PPPasswordField> createState() => _PPPasswordFieldState();
}

class _PPPasswordFieldState extends State<PPPasswordField> {
  late TextEditingController _controller;
  bool _isInternalController = false;
  bool _isObscured = true;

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
  void didUpdateWidget(covariant PPPasswordField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _controller.removeListener(_onTextChanged);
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
    if (widget.showStrengthIndicator) {
      setState(() {});
    }
  }

  /// Computes password strength on a 0–4 scale.
  ///
  /// - 0: empty
  /// - 1: weak (< 8 characters)
  /// - 2: fair (has upper + lower case)
  /// - 3: good (also has a digit)
  /// - 4: strong (also has a special character)
  int _computeStrength(String password) {
    if (password.isEmpty) return 0;
    if (password.length < 8) return 1;

    var score = 1;
    if (password.contains(RegExp('[a-z]')) &&
        password.contains(RegExp('[A-Z]'))) {
      score++;
    }
    if (password.contains(RegExp('[0-9]'))) {
      score++;
    }
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      score++;
    }
    return score;
  }

  Color _strengthColor(int strength) => switch (strength) {
        1 => AppColors.scorePoor,
        2 => AppColors.scoreFair,
        3 => AppColors.scoreGood,
        4 => AppColors.scoreExcellent,
        _ => AppColors.disabled,
      };

  String _strengthLabel(int strength) => switch (strength) {
        1 => 'Weak',
        2 => 'Fair',
        3 => 'Good',
        4 => 'Strong',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final strength = _computeStrength(_controller.text);

    Widget field = Opacity(
      opacity: widget.enabled ? 1.0 : 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _controller,
            focusNode: widget.focusNode,
            obscureText: _isObscured,
            enabled: widget.enabled,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onSubmitted,
            textInputAction: widget.textInputAction,
            autofillHints: widget.autofillHints,
            decoration: InputDecoration(
              labelText: widget.label,
              hintText: widget.hint,
              helperText: widget.helperText,
              helperMaxLines: 2,
              errorText: widget.errorText,
              errorMaxLines: 2,
              suffixIcon: Semantics(
                label: _isObscured ? 'Show password' : 'Hide password',
                button: true,
                child: IconButton(
                  icon: Icon(
                    _isObscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () => setState(() => _isObscured = !_isObscured),
                  tooltip:
                      _isObscured ? 'Show password' : 'Hide password',
                ),
              ),
            ),
          ),
          if (widget.showStrengthIndicator && _controller.text.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.spacing8),
            Row(
              children: List.generate(4, (index) {
                final isActive = index < strength;
                return Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(
                      right: index < 3 ? AppDimensions.spacing4 : 0,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? _strengthColor(strength)
                          : AppColors.outlineVariant,
                      borderRadius: AppDimensions.borderRadiusRound,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: AppDimensions.spacing4),
            Text(
              _strengthLabel(strength),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: _strengthColor(strength),
                  ),
            ),
          ],
        ],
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
