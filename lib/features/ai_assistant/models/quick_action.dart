import 'package:flutter/material.dart';

class QuickAction {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const QuickAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}