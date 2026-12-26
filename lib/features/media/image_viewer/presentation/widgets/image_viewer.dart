import 'dart:io';

import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget imageViewr(File currentImageFile) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.s,
        right: AppSpacing.s,
        top: AppSpacing.xs,
      ),
      child: InteractiveViewer(
        minScale: 0.5,
        maxScale: 6,
        child: Center(
          child: Image.file(currentImageFile, fit: BoxFit.contain),
        ),
      ),
    ),
  );
}
