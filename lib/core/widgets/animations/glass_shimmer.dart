import 'dart:ui';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class GlassShimmer extends StatefulWidget {
  final Widget child;
  const GlassShimmer({super.key, required this.child});

  @override
  State<GlassShimmer> createState() => _GlassShimmerState();
}

class _GlassShimmerState extends State<GlassShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
void initState() {
  super.initState();

  _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  _anim = Tween<double>(
    begin: -0.6,
    end: 1.6,
  ).animate(
    CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeInOutSine,
    ),
  );

  _runShimmer();
}

Future<void> _runShimmer() async {
  await _ctrl.forward(from: 0); // 1st time
  await _ctrl.forward(from: 0); // 2nd time
}

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemeColors.glassShimmerBgColor(context)
          ),
          child: AnimatedBuilder(
            animation: _anim,
            child: widget.child,
            builder: (context, child) {
              return CustomPaint(
                foregroundPainter: _ShimmerPainter(
                  context: context,
                  progress: _anim.value,
                  isDark: isDark,
                ),
                child: child,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ShimmerPainter extends CustomPainter {
  final BuildContext context;
  final double progress;
  final bool isDark;

  const _ShimmerPainter({ required this.context ,required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final bandWidth = size.width * 0.4;
    final shimmerX = size.width * progress;
    final skew = size.height * 0.25;

    final shimmerPeak = AppThemeColors.shimmerPeak(context); // strong center shine

    final shimmerFade = AppThemeColors.shimmerFade(context); // soft fade

    final shader =
        LinearGradient(
          colors: [
            Colors.transparent,
            shimmerPeak,
            shimmerFade,
            Colors.transparent,
          ],
          stops: const [0.0, 0.4, 0.65, 1.0],
        ).createShader(
          Rect.fromLTWH(shimmerX - bandWidth / 2, 0, bandWidth, size.height),
        );

    final path = Path()
      ..moveTo(shimmerX - bandWidth / 2 + skew, 0)
      ..lineTo(shimmerX + bandWidth / 2 + skew, 0)
      ..lineTo(shimmerX + bandWidth / 2 - skew, size.height)
      ..lineTo(shimmerX - bandWidth / 2 - skew, size.height)
      ..close();

    canvas.drawPath(path, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(_ShimmerPainter old) =>
      old.progress != progress || old.isDark != isDark;
}
