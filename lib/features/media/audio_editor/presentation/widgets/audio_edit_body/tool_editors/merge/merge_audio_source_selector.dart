import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class MergeAudioSourceSelector extends StatelessWidget {
  final Color cardColor;
  final Color iconColor;

  final VoidCallback? onChooseAudio;
  final VoidCallback? onRecordAudio;

  const MergeAudioSourceSelector({
    super.key,
    required this.cardColor,
    required this.iconColor,
    this.onChooseAudio,
    this.onRecordAudio,
  });

  @override
  Widget build(BuildContext context) {
    const mergeColor = AppColors.audiomerge;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: _MergeSourceBox(
              icon: Icons.folder_open_rounded,
              text: tr(context, 'choose_audio'),
              color: mergeColor,
              cardColor: cardColor,
              iconColor: iconColor,
              onTap: onChooseAudio,
            ),
          ),

          const SizedBox(width: AppSpacing.sm),
          Text(
            'Or',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.normal),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _MergeSourceBox(
              icon: Icons.mic_none_rounded,
              text: tr(context, 'record_audio'),
              color: mergeColor,
              cardColor: cardColor,
              iconColor: iconColor,
              onTap: onRecordAudio,
            ),
          ),
        ],
      ),
    );
  }
}

class _MergeSourceBox extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  final Color cardColor;
  final Color iconColor;
  final VoidCallback? onTap;

  const _MergeSourceBox({
    required this.icon,
    required this.text,
    required this.color,
    required this.cardColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xs),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(AppRadius.xs),
          ),
          child: CustomPaint(
            painter: _DottedBorderPainter(
              color: color.withValues(alpha: 0.75),
              radius: AppRadius.xs,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 24, color: color),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    text,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: iconColor,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DottedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  _DottedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    const dashWidth = 4.0;
    const gap = 4.0;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0.6, 0.6, size.width - 1.2, size.height - 1.2),
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double distance = 0;

      while (distance < metric.length) {
        final end = (distance + dashWidth).clamp(0, metric.length);

        canvas.drawPath(metric.extractPath(distance, end.toDouble()), paint);

        distance += dashWidth + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DottedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
