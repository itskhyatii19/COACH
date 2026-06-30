// Copyright 2024 PosePilot AI. All rights reserved.

/// Form validators and input validation utilities.
///
/// All validators return `null` if valid, or an error string if invalid.
/// Compatible with Flutter's [TextFormField.validator].
abstract final class Validators {
  /// Validates that the value is not null or empty.
  static String? required(String? value, {String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  /// Validates email format.
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required.';
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(value.trim())) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  /// Validates password strength.
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters.';
    }
    if (!value.contains(RegExp('[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!value.contains(RegExp('[0-9]'))) {
      return 'Password must contain at least one number.';
    }
    return null;
  }

  /// Validates that two values match (e.g., password confirmation).
  static String? match(
    String? value,
    String? other, {
    String fieldName = 'Passwords',
  }) {
    if (value != other) {
      return '$fieldName do not match.';
    }
    return null;
  }

  /// Validates display name.
  static String? displayName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Display name is required.';
    }
    if (value.trim().length < 2) {
      return 'Display name must be at least 2 characters.';
    }
    if (value.trim().length > 50) {
      return 'Display name must be less than 50 characters.';
    }
    return null;
  }

  /// Validates height in centimeters.
  static String? heightCm(String? value) {
    if (value == null || value.isEmpty) return null; // Optional
    final height = double.tryParse(value);
    if (height == null || height < 50 || height > 300) {
      return 'Please enter a valid height (50-300 cm).';
    }
    return null;
  }
}
