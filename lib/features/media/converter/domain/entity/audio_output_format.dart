import 'package:flutter/material.dart';

class AudioOutputFormat {
  final String id;
  final String name;
  final String extension;
  final String description;
  final IconData icon;
  final String encoder;
  final String muxer;
  final String? mimeType;

  const AudioOutputFormat({
    required this.id,
    required this.name,
    required this.extension,
    required this.description,
    required this.icon,
    required this.encoder,
    required this.muxer,
    this.mimeType,
  });
}