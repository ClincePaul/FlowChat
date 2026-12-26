import 'package:flutter/material.dart';

void drawControlPoints({
  required Canvas canvas,
  required Size size,
  required List<Offset> points,
  required Color color,
  int? selectedPointIndex,
  required ThemeData theme,
}) {
  for (int i = 0; i < points.length; i++) {
    final point = Offset(
      points[i].dx * size.width,
      (1.0 - points[i].dy) * size.height,
    );

    final isSelected = selectedPointIndex == i;

    // ----------------------------------------------------------------------
    // Outer glow
    // ----------------------------------------------------------------------

    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(point, isSelected ? 7 : 5, glowPaint);

    // ----------------------------------------------------------------------
    // Inner circle
    // ----------------------------------------------------------------------

    final fillPaint = Paint()
      ..color = theme.colorScheme.surface
      ..style = PaintingStyle.fill;

    canvas.drawCircle(point, isSelected ? 8 : 5, fillPaint);

    // ----------------------------------------------------------------------
    // Border
    // ----------------------------------------------------------------------

    final borderPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = isSelected ? 1.5 : 1;

    canvas.drawCircle(point, isSelected ? 8 : 5, borderPaint);
  }
}
