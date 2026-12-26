import 'package:flutter/material.dart';

class FileInfoSummaryItem {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;

  const FileInfoSummaryItem({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
  });
}
