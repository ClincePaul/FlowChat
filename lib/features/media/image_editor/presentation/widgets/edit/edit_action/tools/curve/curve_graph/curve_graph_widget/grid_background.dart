import 'package:flutter/material.dart';

void drawGrid({required Canvas canvas, required Size size, required ThemeData theme}) {
  final gridPaint = Paint()
    ..color = theme.dividerColor.withValues(alpha: 0.27)
    ..strokeWidth = 0.6;

  // ------------------------------------------------------------------------
  // Vertical
  // ------------------------------------------------------------------------

  for (int i = 1; i < 4; i++) {
    final x = size.width * i / 4;

    canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
  }

  // ------------------------------------------------------------------------
  // Horizontal
  // ------------------------------------------------------------------------

  for (int i = 1; i < 4; i++) {
    final y = size.height * i / 4;

    canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
  }

  // ------------------------------------------------------------------------
  // Border
  // ------------------------------------------------------------------------

  final borderPaint = Paint()
    ..color = theme.dividerColor.withValues(alpha: 0.4)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 0.8;

  canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), borderPaint);
}
