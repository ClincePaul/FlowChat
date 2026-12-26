import 'package:flutter/material.dart';

class DocumentOutputFormat {
  final String id;
  final String name;
  final String extension;
  final String description;
  final IconData icon;
  final String? mimeType;

  const DocumentOutputFormat({
    required this.id,
    required this.name,
    required this.extension,
    required this.description,
    required this.icon,
    this.mimeType,
  });
}