import 'dart:math' as math;
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_stroke.dart';
import 'package:flutter/material.dart';

class ShapePainter {
  const ShapePainter._();

  static void draw({
    required Canvas canvas,
    required Size size,
    required Paint paint,
    required DrawStroke stroke,
  }) {
    if (stroke.startPoint == null || stroke.endPoint == null) {
      return;
    }

    final start = Offset(
      stroke.startPoint!.dx * size.width,
      stroke.startPoint!.dy * size.height,
    );

    final end = Offset(
      stroke.endPoint!.dx * size.width,
      stroke.endPoint!.dy * size.height,
    );

    final rect = Rect.fromPoints(start, end);

    switch (stroke.shape) {
      case DrawingShape.none:
        return;

      case DrawingShape.circle:
        canvas.drawOval(rect, paint);
        return;

      case DrawingShape.rectangle:
        canvas.drawRect(rect, paint);
        return;

      case DrawingShape.line:
        canvas.drawLine(start, end, paint);
        return;

      case DrawingShape.triangle:
        final path = Path()
          ..moveTo((start.dx + end.dx) / 2, start.dy)
          ..lineTo(start.dx, end.dy)
          ..lineTo(end.dx, end.dy)
          ..close();

        canvas.drawPath(path, paint);
        return;

      case DrawingShape.pentagon:
        _drawPentagon( canvas: canvas, rect: rect, paint: paint, ); return;
       

      case DrawingShape.arrow:
        _drawArrow( canvas: canvas, start: start, end: end, paint: paint, ); return;

      case DrawingShape.dots:
        _drawDashedLine(
    canvas: canvas,
    start: start,
    end: end,
    paint: paint,
  );
        return;
    }
  }
}



 void _drawPentagon({
    required Canvas canvas,
    required Rect rect,
    required Paint paint,
  }) {
    final center = rect.center;

    final radius = math.min(
      rect.width,
      rect.height,
    ) / 2;

    final path = Path();

    // Start from the top.
    for (int i = 0; i < 5; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / 5);

      final point = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    path.close();

    canvas.drawPath(path, paint);
  }



 void _drawArrow({
    required Canvas canvas,
    required Offset start,
    required Offset end,
    required Paint paint,
  }) {
    // Main arrow line.
    canvas.drawLine(start, end, paint);

    final direction = end - start;

    if (direction.distance == 0) {
      return;
    }

    final angle = math.atan2(
      direction.dy,
      direction.dx,
    );

    // Arrow-head size scales with the dragged distance.
    final arrowSize = math.min(
      direction.distance * 0.25,
      30.0,
    );

    const arrowAngle = math.pi / 6; // 30°

    final leftPoint = Offset(
      end.dx - arrowSize * math.cos(angle - arrowAngle),
      end.dy - arrowSize * math.sin(angle - arrowAngle),
    );

    final rightPoint = Offset(
      end.dx - arrowSize * math.cos(angle + arrowAngle),
      end.dy - arrowSize * math.sin(angle + arrowAngle),
    );

    final path = Path()
      ..moveTo(leftPoint.dx, leftPoint.dy)
      ..lineTo(end.dx, end.dy)
      ..lineTo(rightPoint.dx, rightPoint.dy);

    canvas.drawPath(path, paint);
  }



 void _drawDashedLine({
  required Canvas canvas,
  required Offset start,
  required Offset end,
  required Paint paint,
}) {
  final direction = end - start;
  final distance = direction.distance;

  if (distance == 0) {
    return;
  }

  final unitDirection = direction / distance;

  const dashLength = 12.0;
  const gapLength = 14.0;

  double currentDistance = 0;

  while (currentDistance < distance) {
    final dashStart = start + unitDirection * currentDistance;

    final dashEndDistance = math.min(
      currentDistance + dashLength,
      distance,
    );

    final dashEnd = start + unitDirection * dashEndDistance;

    canvas.drawLine(
      dashStart,
      dashEnd,
      paint,
    );

    currentDistance += dashLength + gapLength;
  }
}