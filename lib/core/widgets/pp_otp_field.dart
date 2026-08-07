// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';
import 'package:posepilot_ai/core/constants/app_typography.dart';

/// An OTP / PIN code input widget with automatic focus management,
/// paste support, and backspace navigation.
///
/// Renders a row of individual digit cells styled with the PosePilot
/// design system. Each cell auto-advances focus to the next cell on
/// digit entry, and backspace navigates to the previous cell.
///
/// Usage:
/// ```dart
/// PPOtpField(
///   length: 6,
///   onCompleted: (code) => ref.read(authProvider.notifier).verifyOtp(code),
/// )
/// ```
class PPOtpField extends StatefulWidget {
  /// Creates a PosePilot OTP input field.
  const PPOtpField({
    super.key,
    this.length = 6,
    this.onCompleted,
    this.onChanged,
    this.errorText,
    this.enabled = true,
    this.obscureText = false,
    this.autofocus = true,
    this.semanticLabel = 'OTP code',
  }) : assert(length >= 4 && length <= 8, 'OTP length must be 4–8');

  /// Number of digit cells. Must be between 4 and 8.
  final int length;

  /// Called when all cells are filled with digits.
  final ValueChanged<String>? onCompleted;

  /// Called on every change with the current partial code.
  final ValueChanged<String>? onChanged;

  /// Error text shown below the cells.
  final String? errorText;

  /// Whether the cells are interactive.
  final bool enabled;

  /// Whether to obscure entered digits (show dots instead).
  final bool obscureText;

  /// Whether the first cell auto-focuses on mount.
  final bool autofocus;

  /// Accessibility label for screen readers.
  final String semanticLabel;

  @override
  State<PPOtpField> createState() => _PPOtpFieldState();
}

class _PPOtpFieldState extends State<PPOtpField> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _currentCode =>
      _controllers.map((c) => c.text).join();

  void _onChanged(int index, String value) {
    // Handle paste of full OTP code.
    if (value.length > 1) {
      _handlePaste(value);
      return;
    }

    if (value.length == 1 && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    _notifyListeners();
  }

  void _handlePaste(String pastedText) {
    final digits = pastedText
        .replaceAll(RegExp('[^0-9]'), '')
        .characters
        .take(widget.length)
        .toList();

    for (var i = 0; i < widget.length; i++) {
      _controllers[i].text = i < digits.length ? digits[i] : '';
    }

    final focusIndex =
        digits.length >= widget.length ? widget.length - 1 : digits.length;
    _focusNodes[focusIndex.clamp(0, widget.length - 1)].requestFocus();

    _notifyListeners();
  }

  void _onKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _controllers[index - 1].clear();
        _focusNodes[index - 1].requestFocus();
        _notifyListeners();
      }
    }
  }

  void _notifyListeners() {
    final code = _currentCode;
    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasError = widget.errorText != null;

    return Semantics(
      label: widget.semanticLabel,
      child: Opacity(
        opacity: widget.enabled ? 1.0 : 0.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spacing4,
                  ),
                  child: SizedBox(
                    width: 48,
                    height: 56,
                    child: KeyboardListener(
                      focusNode: FocusNode(),
                      onKeyEvent: (event) => _onKeyEvent(index, event),
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        enabled: widget.enabled,
                        autofocus: widget.autofocus && index == 0,
                        obscureText: widget.obscureText,
                        textAlign: TextAlign.center,
                        style: AppTypography.monospace,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          counterText: '',
                          contentPadding: EdgeInsets.zero,
                          filled: true,
                          fillColor: AppColors.surfaceContainerLow,
                          border: OutlineInputBorder(
                            borderRadius: AppDimensions.borderRadiusMedium,
                            borderSide: BorderSide(
                              color: hasError
                                  ? AppColors.error
                                  : AppColors.outlineVariant,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: AppDimensions.borderRadiusMedium,
                            borderSide: BorderSide(
                              color: hasError
                                  ? AppColors.error
                                  : AppColors.outlineVariant,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: AppDimensions.borderRadiusMedium,
                            borderSide: BorderSide(
                              color: hasError
                                  ? AppColors.error
                                  : AppColors.primary,
                              width: 2,
                            ),
                          ),
                        ),
                        onChanged: (value) => _onChanged(index, value),
                      ),
                    ),
                  ),
                );
              }),
            ),
            if (hasError) ...[
              const SizedBox(height: AppDimensions.spacing8),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing4,
                ),
                child: Text(
                  widget.errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
