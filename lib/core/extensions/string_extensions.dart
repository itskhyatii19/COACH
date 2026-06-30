// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

/// Extensions on [String] for common text transformations.
///
/// Provides utility methods used throughout the UI and data layers
/// for formatting, validation, and text manipulation.
///
/// Usage:
/// ```dart
/// 'hello world'.capitalize();   // 'Hello world'
/// 'hello world'.toTitleCase();  // 'Hello World'
/// 'Long text here'.truncate(8); // 'Long tex…'
/// ''.nullIfEmpty;               // null
/// 'a@b.com'.isValidEmail;       // true
/// ```
extension StringExtensions on String {
  /// Capitalizes the first letter of the string.
  ///
  /// Returns the original string if it is empty.
  ///
  /// Example: `'hello world'.capitalize()` → `'Hello world'`
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Converts a string to title case (each word capitalized).
  ///
  /// Splits on spaces and capitalizes the first letter of each word.
  /// Returns the original string if it is empty.
  ///
  /// Example: `'hello world'.toTitleCase()` → `'Hello World'`
  String toTitleCase() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  /// Returns the string truncated to [maxLength] characters with
  /// an appended [suffix].
  ///
  /// If the string length is less than or equal to [maxLength],
  /// returns the original string unchanged.
  ///
  /// Example: `'Hello World'.truncate(5)` → `'Hello…'`
  String truncate(int maxLength, {String suffix = '…'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }

  /// Returns `null` if the string is empty, otherwise returns
  /// itself.
  ///
  /// Useful for converting empty form fields to null values
  /// for optional parameters.
  ///
  /// Example: `''.nullIfEmpty` → `null`
  String? get nullIfEmpty => isEmpty ? null : this;

  /// Returns `true` if the string matches a basic email pattern.
  ///
  /// Uses a simple regex suitable for client-side validation.
  /// Server-side validation should always be the source of truth.
  ///
  /// Example: `'user@example.com'.isValidEmail` → `true`
  bool get isValidEmail {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(this);
  }
}
