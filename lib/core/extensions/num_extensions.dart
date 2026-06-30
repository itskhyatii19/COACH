// Copyright 2024 PosePilot AI. All rights reserved.
// Use of this source code is governed by a BSD-style license.

import 'dart:math' as math;

/// Extensions on [num] for common mathematical operations
/// used in the AI pipeline and UI calculations.
///
/// Usage:
/// ```dart
/// final radians = 45.toRadians;       // 0.7854 rad
/// final degrees = math.pi.toDegrees;  // 180.0°
/// final clamped = 105.clampScore();   // 100
/// final pct = 0.756.toPercentString(); // "75.6%"
/// ```
extension NumExtensions on num {
  /// Converts this value from degrees to radians.
  ///
  /// Example: `90.toRadians` → `1.5707963...` (π/2)
  double get toRadians => this * (math.pi / 180);

  /// Converts this value from radians to degrees.
  ///
  /// Example: `math.pi.toDegrees` → `180.0`
  double get toDegrees => this * (180 / math.pi);

  /// Clamps the value between [min] and [max].
  ///
  /// Semantic alias for readability in scoring calculations.
  /// Defaults to the standard 0–100 score range.
  ///
  /// Example: `105.clampScore()` → `100`
  num clampScore({num min = 0, num max = 100}) => clamp(min, max);

  /// Returns the value as a percentage string.
  ///
  /// Multiplies by 100 and formats with [decimals] decimal places.
  ///
  /// Example: `0.756.toPercentString()` → `"75.6%"`
  String toPercentString({int decimals = 1}) =>
      '${(this * 100).toStringAsFixed(decimals)}%';

  /// Linearly interpolates between [begin] and [end] using this
  /// value as the interpolation factor `t`.
  ///
  /// When `t = 0` returns [begin], when `t = 1` returns [end].
  ///
  /// Example: `0.5.lerp(0, 100)` → `50.0`
  double lerp(double begin, double end) =>
      begin + (end - begin) * toDouble();
}

/// Extensions specific to [double] for precision handling.
///
/// Usage:
/// ```dart
/// final rounded = 3.14159.toPrecision(2); // 3.14
/// ```
extension DoubleExtensions on double {
  /// Rounds to [places] decimal places.
  ///
  /// Uses `round()` internally for standard rounding behavior.
  ///
  /// Example: `3.14159.toPrecision(2)` → `3.14`
  double toPrecision(int places) {
    final mod = math.pow(10.0, places);
    return (this * mod).round() / mod;
  }
}
