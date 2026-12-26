import 'dart:math' as math;
import 'package:flutter/material.dart';

class VignetteOverlay extends StatelessWidget {
  final double vignette;

  const VignetteOverlay({
    super.key,
    required this.vignette,
  });

  @override
  Widget build(BuildContext context) {
    if (vignette <= 0) {
      return const SizedBox.shrink();
    }

    final intensity = math.pow(
      vignette.clamp(0.0, 1.0),
      0.65,
    ).toDouble();

    return IgnorePointer(
      child: ClipRect(
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,

              /// IMPORTANT: keeps circle effect like Snapseed
              radius: 0.6 + (1.0 - intensity) * 0.6,

              colors: [
                Colors.transparent,

                /// edge darkness
                Colors.black.withValues(alpha:intensity * 0.75),
              ],

              stops: const [0.4, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}