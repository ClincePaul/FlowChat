import 'package:flutter/material.dart';

class ImageCoordinateMapper {
  static Rect calculateImageRect({
    required Size containerSize,
    required double aspectRatio,
  }) {
    final containerAspect =
        containerSize.width / containerSize.height;

    if (containerAspect > aspectRatio) {
      final drawHeight = containerSize.height;
      final drawWidth = drawHeight * aspectRatio;

      return Rect.fromLTWH(
        (containerSize.width - drawWidth) / 2,
        0,
        drawWidth,
        drawHeight,
      );
    }

    final drawWidth = containerSize.width;
    final drawHeight = drawWidth / aspectRatio;

    return Rect.fromLTWH(
      0,
      (containerSize.height - drawHeight) / 2,
      drawWidth,
      drawHeight,
    );
  }
}