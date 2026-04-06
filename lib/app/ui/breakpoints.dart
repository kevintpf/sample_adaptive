import 'package:flutter/material.dart';

/// Standard breakpoints for responsive design.
///
/// Use these values to distinguish between different screen sizes:
/// - **Small**: Mobile devices (Portrait)
/// - **Medium**: Tablets, large phones (Landscape)
/// - **Large**: Desktop, large tablets (Landscape)
class Breakpoints {
  /// Maximum width for small screens (Mobile).
  static const double small = 600;

  /// Maximum width for medium screens (Tablet).
  static const double medium = 1200;

  /// Returns whether the current screen is considered small.
  static bool isSmall(BuildContext context) =>
      MediaQuery.sizeOf(context).width < small;

  /// Returns whether the current screen is considered medium.
  static bool isMedium(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= small &&
      MediaQuery.sizeOf(context).width < medium;

  /// Returns whether the current screen is considered large.
  static bool isLarge(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= medium;
}
