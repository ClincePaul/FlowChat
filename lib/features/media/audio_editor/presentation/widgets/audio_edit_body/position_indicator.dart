import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class PositionIndicator extends StatelessWidget {
  final Duration position;
  final Duration duration;
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String? selectedToolName;

  const PositionIndicator({
    super.key,
    required this.position,
    required this.duration,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    this.selectedToolName,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
     color: cardColor,
      child: Row(
        children: [
          // Position
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
               tr(context, 'position'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: iconColor,
                  fontWeight: FontWeight.normal,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                formatDurationPrecise(position),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(width: AppSpacing.lg),

          // Total
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr(context, 'total'),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: iconColor,
                  fontWeight: FontWeight.normal,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
               formatDurationPrecise(duration),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(color: screenBgColor),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${tr(context, 'selected')} : ',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: iconColor,
                    fontWeight: FontWeight.normal,
                    fontSize: 10
                  ),
                ),
                Text(
                  tr(context,selectedToolName ?? 'None'),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 10.5
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
