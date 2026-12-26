import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class RecordingWaveform extends StatelessWidget {
  final List<double> levels;

  const RecordingWaveform({super.key, required this.levels});

  static const double _height = 48;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _height,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppThemeColors.audioRecordingBorderColor(context),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xs),
        child: CustomPaint(
          size: Size.infinite,
          painter: _WaveformPainter(
            levels: levels,
            barColor: AppThemeColors.textFieldSuffixIconColor(context),
          ),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> levels;
  final Color barColor;

  _WaveformPainter({required this.levels, required this.barColor});

  static const double _barWidth = 1.8;
  static const double _gap = 4; // change this to adjust spacing
  static const double _minBarHeight = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = barColor;
    const double step = _barWidth + _gap;
    final double maxBarHeight = size.height - 12;
    final double centerY = size.height / 2;

    // +1 so the last bar is partly clipped at the left edge instead of missing
    final int maxBars = (size.width / step).ceil() + 1;
    final int count = levels.length < maxBars ? levels.length : maxBars;

    for (int i = 0; i < count; i++) {
      // i = 0 is the newest level, drawn at the right edge
      final double level = levels[levels.length - 1 - i].clamp(0.0, 1.0);
      final double x = size.width - _gap / 2 - _barWidth - i * step;
      final double h = _minBarHeight + level * (maxBarHeight - _minBarHeight);

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, centerY - h / 2, _barWidth, h),
          const Radius.circular(10),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) => true;
}
