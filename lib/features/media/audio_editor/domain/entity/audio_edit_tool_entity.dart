import 'package:flutter/material.dart';

class AudioEditToolEntity {
  final String id;
  final String labelKey;
  final IconData icon;
  final String description;
  final Color iconColor;

  const AudioEditToolEntity({
    required this.id,
    required this.labelKey,
    required this.icon,
    required this.description,
    required this.iconColor,
  });
}