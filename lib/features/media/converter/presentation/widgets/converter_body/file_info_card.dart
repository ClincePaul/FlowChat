import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/blink/blink_any_widget.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/file_info_summary_item.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FileInfoCard extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String statusText;
  final Color statusColor;
  final IconData statusIcon;
  final List<FileInfoSummaryItem> summaryItems;

  const FileInfoCard({
    super.key,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    required this.statusText,
    required this.statusColor,
    required this.statusIcon,
    required this.summaryItems,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaInfoState = ref.watch(mediaInfoViewModelProvider);

    return Container(
      width: double.infinity,
      padding: AppPadding.screenPadding,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppRadius.xsPlus),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              BlinkingWidget(
                child: Icon(
                  Icons.circle,
                  size: AppIconSize.iconxxxs - 1,
                  color: statusColor,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                tr(context, 'source_file'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              Text(
                statusText,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.mdPlus),

          BottomSheetHeader(
            fileName: mediaInfoState.fileName,
            buttonColor: statusColor,
            iconColor: Colors.white,
            headerIcon: statusIcon, //Icons.audiotrack_rounded,
            headingMainTxt: mediaInfoState.fileName,
            showCloseButton: false,
            mainTxtStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.normal,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  context,
                  icon: summaryItems[0].icon,
                  label: summaryItems[0].label,
                  value: summaryItems[0].value,
                  screenBgColor: screenBgColor,
                  iconColor: iconColor,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _buildSummaryItem(
                  context,
                  icon: summaryItems[1].icon,
                  label: summaryItems[1].label,
                  value: summaryItems[1].value,
                  screenBgColor: screenBgColor,
                  iconColor: iconColor,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _buildSummaryItem(
                  context,
                  icon: summaryItems[2].icon,
                  label: summaryItems[2].label,
                  value: summaryItems[2].value,
                  screenBgColor: screenBgColor,
                  iconColor: iconColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color screenBgColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.s,
      ),
      decoration: BoxDecoration(
        color: screenBgColor,
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 9.5,
              fontWeight: FontWeight.normal,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
