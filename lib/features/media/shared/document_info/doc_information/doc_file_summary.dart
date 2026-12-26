import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/shared/document_info/model/doc_info_state.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget docbuildFileSummary({
  required BuildContext context,
  required DocumentInfoData info,
  required Color buttonColor,
  required Color iconColor,
}) {
  return Row(
    children: [
      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.description_outlined,
          label: tr(context, 'document_info_type'),
          value: info.extension,
          buttonColor: buttonColor,
          iconColor: iconColor
        ),
      ),

      const SizedBox(width: AppSpacing.smPlus),

      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.storage_outlined,
          label: tr(context, 'document_info_size'),
          value: info.fileSize,
          buttonColor: buttonColor,
          iconColor: iconColor
        ),
      ),

      const SizedBox(width: AppSpacing.smPlus),

      Expanded(
        child: _buildSummaryItem(
          context,
          icon: Icons.category_outlined,
          label: tr(context, 'document_info_category'),
          value: info.fileCategory,
          buttonColor: buttonColor,
          iconColor: iconColor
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
        Icon(icon, size: AppIconSize.iconMd, color: iconColor),

        const SizedBox(height: AppSpacing.xs),

        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 8.8),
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
