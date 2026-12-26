import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/shared/image_info/model/image_info_state.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildFileSummary(
  BuildContext context,
   ImageInfoData? imageInfo,
   Color buttonColorValue,
   Color iconColorValue,
   ) {
  return Row(
    children: [
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.insert_drive_file_outlined,
          label: tr(context,'image_info_type'),
          value: imageInfo!.fileType,
          buttonColorValue: buttonColorValue,
          iconColorValue: iconColorValue
        ),
      ),
      const SizedBox(width: AppSpacing.smPlus),
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.aspect_ratio,
          label: tr(context,'image_info_size'),
          value: imageInfo.fileSize,
           buttonColorValue: buttonColorValue,
          iconColorValue: iconColorValue
        ),
      ),
      const SizedBox(width: AppSpacing.smPlus),
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.photo_size_select_large_outlined,
          label: tr(context,'image_info_resolution'),
          value: imageInfo.megapixels,
           buttonColorValue: buttonColorValue,
          iconColorValue: iconColorValue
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
  required Color buttonColorValue,
  required Color iconColorValue,
}) {


  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: buttonColorValue,
      borderRadius: BorderRadius.circular(AppRadius.xsPlus),
    ),
    child: Column(
      children: [
        Icon(icon, size: 18, color: iconColorValue),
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
