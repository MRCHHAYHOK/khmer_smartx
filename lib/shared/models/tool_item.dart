import 'package:flutter/material.dart';

class ToolItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  // NEW
  final String category;

  final bool isPremium;

  const ToolItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.category,
    this.isPremium = false,
  });
}