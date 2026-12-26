import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flutter/material.dart';

class CurvePresetPreview extends StatelessWidget {
  final CurvePresetEntity preset;
  final ThemeData theme;

  const CurvePresetPreview({
    super.key,
    required this.preset,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CurvePresetPreviewPainter(
        preset: preset,
        theme: theme,
      ),
      size: Size.infinite,
    );
  }
}

class _CurvePresetPreviewPainter extends CustomPainter {
  final CurvePresetEntity preset;
  final ThemeData theme;

  const _CurvePresetPreviewPainter({
    required this.preset,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }

    _drawGrid(canvas, size);

    _drawCurve(
      canvas,
      size,
      preset.red,
      Colors.red,
    );

    _drawCurve(
      canvas,
      size,
      preset.green,
      Colors.green,
    );

    _drawCurve(
      canvas,
      size,
      preset.blue,
      Colors.blue,
    );
  }

  // ==========================================================================
  // GRID
  // ==========================================================================

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.dividerColor.withValues(alpha: 0.12)
      ..strokeWidth = 0.5;

    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );
  }

  // ==========================================================================
  // CURVE
  // ==========================================================================

  void _drawCurve(
    Canvas canvas,
    Size size,
    List<CurvePointEntity> points,
    Color color,
  ) {
    if (points.isEmpty) {
      return;
    }

    final path = Path();

    final first = _toOffset(
      points.first,
      size,
    );

    path.moveTo(
      first.dx,
      first.dy,
    );

    for (int i = 1; i < points.length; i++) {
      final current = _toOffset(
        points[i],
        size,
      );

      final previous = _toOffset(
        points[i - 1],
        size,
      );

      final controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        previous.dy,
      );

      final controlPoint2 = Offset(
        current.dx - (current.dx - previous.dx) / 2,
        current.dy,
      );

      path.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }

    final paint = Paint()
      ..color = color.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(
      path,
      paint,
    );
  }

  // ==========================================================================
  // NORMALIZED POINT → SCREEN POINT
  // ==========================================================================

  Offset _toOffset(
    CurvePointEntity point,
    Size size,
  ) {
    return Offset(
      point.x * size.width,
      (1 - point.y) * size.height,
    );
  }

  @override
  bool shouldRepaint(
    covariant _CurvePresetPreviewPainter oldDelegate,
  ) {
    return oldDelegate.preset != preset ||
        oldDelegate.theme != theme;
  }
}