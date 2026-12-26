import 'package:flutter/material.dart';

class ImageOutputFormat {
  final String id;
  final String name;
  final String extension;
  final String description;
  final IconData icon;
  final String? mimeType;
  final bool supportsTransparency;

  const ImageOutputFormat({
    required this.id,
    required this.name,
    required this.extension,
    required this.description,
    required this.icon,
    this.mimeType,
    this.supportsTransparency = false,
  });
}