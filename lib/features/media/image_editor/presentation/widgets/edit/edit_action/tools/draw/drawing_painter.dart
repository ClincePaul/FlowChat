import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_stroke.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/shapes/shape_painter.dart';
import 'package:flutter/material.dart';

class DrawingPainter extends CustomPainter {
  final List<DrawStroke> strokes;
  final DrawStroke? currentStroke;

  const DrawingPainter({
    required this.strokes,
    required this.currentStroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Required for BlendMode.clear to work correctly.
    canvas.saveLayer(
      Offset.zero & size,
      Paint(),
    );

    for (final stroke in strokes) {
      _drawStroke(
        canvas,
        size,
        stroke,
      );
    }

    if (currentStroke != null) {
      _drawStroke(
        canvas,
        size,
        currentStroke!,
      );
    }

    canvas.restore();
  }

  void _drawStroke(
    Canvas canvas,
    Size size,
    DrawStroke stroke,
  ) {
    final scale = size.width / 360.0;

    final scaledThickness = stroke.thickness * scale;

    final paint = Paint()
      ..strokeWidth = scaledThickness
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    // ------------------------------------------------------------
    // ERASER
    // ------------------------------------------------------------
    if (stroke.tool == DrawingToolType.eraser) {
      paint
        ..blendMode = BlendMode.clear
        ..color = Colors.transparent;
    } else {
      paint
        ..blendMode = BlendMode.srcOver
        ..color = stroke.color;
    }

    // ------------------------------------------------------------
    // SHAPE
    // ------------------------------------------------------------
    if (stroke.shape != DrawingShape.none) {
      ShapePainter.draw(
        canvas: canvas,
        size: size,
        paint: paint,
        stroke: stroke,
      );

      return;
    }

    // ------------------------------------------------------------
    // FREEHAND
    // ------------------------------------------------------------
    if (stroke.points.isEmpty) {
      return;
    }

    final scaledPoints = stroke.points
        .map(
          (point) => Offset(
            point.dx * size.width,
            point.dy * size.height,
          ),
        )
        .toList();

    // ------------------------------------------------------------
    // SINGLE POINT
    // ------------------------------------------------------------
    if (scaledPoints.length == 1) {
      final dotPaint = Paint()
        ..color = paint.color
        ..blendMode = paint.blendMode
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;

      canvas.drawCircle(
        scaledPoints.first,
        scaledThickness / 2,
        dotPaint,
      );

      return;
    }

    // ------------------------------------------------------------
    // SMOOTH FREEHAND PATH
    // ------------------------------------------------------------
    final path = Path()
      ..moveTo(
        scaledPoints.first.dx,
        scaledPoints.first.dy,
      );

    for (int i = 1; i < scaledPoints.length - 1; i++) {
      final current = scaledPoints[i];
      final next = scaledPoints[i + 1];

      final midPoint = Offset(
        (current.dx + next.dx) / 2,
        (current.dy + next.dy) / 2,
      );

      path.quadraticBezierTo(
        current.dx,
        current.dy,
        midPoint.dx,
        midPoint.dy,
      );
    }

    path.lineTo(
      scaledPoints.last.dx,
      scaledPoints.last.dy,
    );

    canvas.drawPath(
      path,
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant DrawingPainter oldDelegate,
  ) {
    return true;
  }
}

