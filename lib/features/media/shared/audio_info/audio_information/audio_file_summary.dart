import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/shared/audio_info/model/audio_info_state.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget audiobuildFileSummary({
  required BuildContext context,
  required AudioInfoData audioInfo,
  required Color buttonColor,
  required Color iconColor,
}) {
  return Row(
    children: [
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.insert_drive_file_outlined,
          label: tr(context, 'audio_info_type'),
          value: audioInfo.fileType,
          buttonColor: buttonColor,
          iconColor: iconColor,
        ),
      ),
      const SizedBox(width: AppSpacing.smPlus),
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.storage_outlined,
          label: tr(context, 'audio_info_size'),
          value: audioInfo.fileSize,
          buttonColor: buttonColor,
          iconColor: iconColor,
        ),
      ),
      const SizedBox(width: AppSpacing.smPlus),
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.timer_outlined,
          label: tr(context, 'audio_info_duration'),
          value: audioInfo.duration,
          buttonColor: buttonColor,
          iconColor: iconColor,
        ),
      ),
    ],
  );
}

Widget _buildSummaryItem(
  BuildContext context, {
  required IconData icon,
  required String label,
  required String value,
  required Color buttonColor,
  required Color iconColor,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: buttonColor,
      borderRadius: BorderRadius.circular(AppRadius.xsPlus),
    ),
    child: Column(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 8.8,
            fontWeight: FontWeight.normal,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
