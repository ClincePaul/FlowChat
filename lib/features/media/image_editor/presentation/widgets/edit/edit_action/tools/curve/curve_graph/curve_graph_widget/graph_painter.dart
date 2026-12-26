import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_channel.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/curve_graph_widget/control_circle_points.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/curve_graph_widget/graph_paths.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/curve_graph_widget/grid_background.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/material.dart';

class CurveGraphPainter extends CustomPainter {
  final Map<CurveChannel, List<Offset>> channels;
  final CurveChannel selectedChannel;
  final int? selectedPointIndex;
  final ThemeData theme;
  final BuildContext context;

  const CurveGraphPainter({
    required this.channels,
    required this.selectedChannel,
    required this.selectedPointIndex,
    required this.theme,
    required this.context,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }

    drawGrid(canvas: canvas, size: size, theme: theme);
    _drawRgbaLabel(canvas);
    _drawCurves(canvas, size);
  }

void _drawRgbaLabel(Canvas canvas) {
  const text = 'RGBA';

  final textPainter = TextPainter(
    text:  TextSpan(
      text: text,
      style: TextStyle(
        color: AppThemeColors.curveGraphRgbaTextColor(context),
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    ),
    textDirection: TextDirection.ltr,
  );

  textPainter.layout();

  const left = 0.0;
  const top = 0.0;
  const horizontalPadding = 5.0;
  const verticalPadding = 3.0;

  final rect = Rect.fromLTWH(
    left,
    top,
    textPainter.width + horizontalPadding * 2,
    textPainter.height + verticalPadding * 2,
  );

  final borderPaint = Paint()
    ..color = AppThemeColors.curveGraphLineColor(context).withValues(alpha: 0.7)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 0.7;

  final path = Path()
    ..moveTo(rect.left, rect.bottom)
    ..lineTo(rect.right, rect.bottom)
    ..moveTo(rect.right, rect.top)
    ..lineTo(rect.right, rect.bottom);

  canvas.drawPath(path, borderPaint);

  // Text
  textPainter.paint(
    canvas,
    Offset(
      rect.left + horizontalPadding,
      rect.top + verticalPadding,
    ),
  );
} // ==========================================================================
  // CURVES
  // ==========================================================================

  void _drawCurves(Canvas canvas, Size size) {
    // ------------------------------------------------------------------------
    // Draw inactive curves first.
    // ------------------------------------------------------------------------

    for (final channel in CurveChannel.values) {
      if (channel == selectedChannel) {
        continue;
      }
      _drawCurve(channel: channel, size: size, selected: false, canvas: canvas);
    }

    // ------------------------------------------------------------------------
    // Draw selected curve last.
    // ------------------------------------------------------------------------

    _drawCurve(
      channel: selectedChannel,
      size: size,
      selected: true,
      canvas: canvas,
    );
  }

  // ==========================================================================
  // SINGLE CURVE
  // ==========================================================================

  void _drawCurve({
    required Size size,
    required CurveChannel channel,
    required bool selected,
    required Canvas canvas,
  }) {
    final points = channels[channel];

    if (points == null || points.isEmpty) {
      return;
    }

    final path = createSmoothPath(points, size);

    final curveColor = channel == CurveChannel.alpha
        ? AppThemeColors.curveGraphLineColor(context)
        : channel.color;

    // ------------------------------------------------------------------------
    // GLOW
    // ------------------------------------------------------------------------

    if (selected) {
      final glowPaint = Paint()
        ..color = curveColor.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

      canvas.drawPath(path, glowPaint);
    }

    // ------------------------------------------------------------------------
    // CURVE
    // ------------------------------------------------------------------------

    final curvePaint = Paint()
      ..color = curveColor.withValues(alpha: selected ? 0.98 : 0.60)
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 2.0 : 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, curvePaint);

    // ------------------------------------------------------------------------
    // CONTROL POINTS
    // ------------------------------------------------------------------------

    if (selected) {
      drawControlPoints(
        canvas: canvas,
        color: curveColor,
        points: points,
        size: size,
        selectedPointIndex: selectedPointIndex,
        theme: theme,
      );
    }
 
  }

  @override
  bool shouldRepaint(covariant CurveGraphPainter oldDelegate) {
    return oldDelegate.channels != channels ||
        oldDelegate.selectedChannel != selectedChannel ||
        oldDelegate.selectedPointIndex != selectedPointIndex ||
        oldDelegate.theme != theme;
  }
}
