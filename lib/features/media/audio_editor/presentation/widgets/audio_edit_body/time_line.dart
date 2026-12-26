import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AudioTimelineRuler extends StatelessWidget {
  final Duration duration;
  final Color iconColor;

  const AudioTimelineRuler({
    super.key,
    required this.duration,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    const tickCount = 8;
    final totalMs = duration.inMilliseconds;
    final labels = List<String>.generate(tickCount, (index) {
      if (totalMs <= 0) {
        return formatDuration(Duration.zero);
      }
      final tickMs = (totalMs * index) ~/ (tickCount - 1);
      return formatDuration(Duration(milliseconds: tickMs));
    });

    return SizedBox(
      height: 30,
      child: Row(
        children: List.generate(labels.length, (index) {
          return Expanded(
            child: Column(
              children: [
                Container(
                  width: 1,
                  height: index % 2 == 0 ? 12 : 5,
                  color: iconColor.withValues(alpha: 0.35),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Align(
                  alignment: index == 0
                      ? Alignment.centerLeft
                      : index == labels.length - 1
                      ? Alignment.centerRight
                      : Alignment.center,
                  child: Text(
                    labels[index],
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
