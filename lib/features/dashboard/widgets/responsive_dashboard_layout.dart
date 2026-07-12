import 'package:flutter/material.dart';

class ResponsiveDashboardLayout extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveDashboardLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 1200) {
      return desktop;
    }

    if (width >= 700) {
      return tablet;
    }

    return mobile;
  }
}