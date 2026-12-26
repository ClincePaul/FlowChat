  import 'package:flutter/material.dart';

Path createSmoothPath(List<Offset> points, Size size) {
    final canvasPoints = points
        .map(
          (point) =>
              Offset(point.dx * size.width, (1.0 - point.dy) * size.height),
        )
        .toList();

    final path = Path();

    if (canvasPoints.isEmpty) {
      return path;
    }

    // ------------------------------------------------------------------------
    // One point
    // ------------------------------------------------------------------------

    if (canvasPoints.length == 1) {
      path.moveTo(canvasPoints.first.dx, canvasPoints.first.dy);

      return path;
    }

    // ------------------------------------------------------------------------
    // Two points
    // ------------------------------------------------------------------------

    if (canvasPoints.length == 2) {
      path.moveTo(canvasPoints.first.dx, canvasPoints.first.dy);

      path.lineTo(canvasPoints.last.dx, canvasPoints.last.dy);

      return path;
    }

    // ------------------------------------------------------------------------
    // Three or more points
    // ------------------------------------------------------------------------

    path.moveTo(canvasPoints.first.dx, canvasPoints.first.dy);

    for (int i = 0; i < canvasPoints.length - 1; i++) {
      final p0 = i == 0 ? canvasPoints[i] : canvasPoints[i - 1];

      final p1 = canvasPoints[i];

      final p2 = canvasPoints[i + 1];

      final p3 = i + 2 < canvasPoints.length ? canvasPoints[i + 2] : p2;

      final controlPoint1 = Offset(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
      );

      final controlPoint2 = Offset(
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
      );

      path.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        p2.dx,
        p2.dy,
      );
    }

    return path;
  }
