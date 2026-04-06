import 'package:flutter/material.dart';
import 'package:sample_app/app/ui/breakpoints.dart';

/// A utility widget that provides a declarative way to define different
/// layouts for various screen sizes.
///
/// It uses [LayoutBuilder] to rebuild when the constraints change and
/// selects the appropriate widget based on [Breakpoints].
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.mobile,
    this.tablet,
    this.desktop,
    super.key,
  });

  /// The widget to display on small screens (Mobile).
  final Widget mobile;

  /// The widget to display on medium screens (Tablet).
  ///
  /// If null, [mobile] will be used.
  final Widget? tablet;

  /// The widget to display on large screens (Desktop).
  ///
  /// If null, [tablet] (if provided) or [mobile] will be used.
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= Breakpoints.medium) {
          return desktop ?? tablet ?? mobile;
        }
        if (constraints.maxWidth >= Breakpoints.small) {
          return tablet ?? mobile;
        }
        return mobile;
      },
    );
  }
}
