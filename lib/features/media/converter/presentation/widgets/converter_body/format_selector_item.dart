import 'package:flutter/material.dart';

class FormatSelectorItem {
  final String id;
  final IconData icon;
  final String title;
  final String description;
  final Color? iconColor;

  const FormatSelectorItem({
    required this.id,
    required this.icon,
    required this.title,
    required this.description,
    required this.iconColor,
  });
}