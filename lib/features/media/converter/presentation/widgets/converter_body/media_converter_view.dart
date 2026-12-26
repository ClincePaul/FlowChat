import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/file_info_card.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/file_info_summary_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/format_selector_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/output_format_selector.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class MediaConverterView extends StatefulWidget {
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String statusText;
  final Color statusColor;
  final IconData statusIcon;
  final List<FileInfoSummaryItem> summaryItems;
  final List<FormatSelectorItem> formats;
  final String? selectedFormatId;
  final ValueChanged<String> onFormatSelected;
  final Future<void> Function() onConvert;

  const MediaConverterView({
    super.key,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    required this.statusText,
    required this.statusColor,
    required this.statusIcon,
    required this.summaryItems,
    required this.formats,
    required this.selectedFormatId,
    required this.onFormatSelected,
    required this.onConvert,
  });

  @override
  State<MediaConverterView> createState() => _MediaConverterViewState();
}

class _MediaConverterViewState extends State<MediaConverterView> {


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.sm,
        right: AppSpacing.sm,
        bottom: AppSpacing.s,
      ),
      child: Column(
        children: [
          
          FileInfoCard(
            cardColor: widget.cardColor,
            iconColor: widget.iconColor,
            statusText: widget.statusText,
            statusColor: widget.statusColor,
            summaryItems: widget.summaryItems,
            statusIcon: widget.statusIcon,
            screenBgColor: widget.screenBgColor,
          ),

          const SizedBox(height: AppSpacing.mdPlus),

          // Takes all remaining available height.
          Expanded(
            child: FormatSelector(
              cardColor: widget.cardColor,
              iconColor: widget.iconColor,
              formats: widget.formats,
              selectedFormatId: widget.selectedFormatId,
              onFormatSelected: (selectedId) {
                widget.onFormatSelected(selectedId);
              },
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          PrimaryButton(
            text: tr(context, 'convert'),
            icon: Icons.auto_awesome,
            iconTextGap: AppSpacing.sm,
            onPressed: () async {
              HapticUtils.tap();
              showDialog<void>(
                context: context,
                barrierDismissible: false,
                barrierColor: AppColors.loadingBarrierColor.withValues(
                  alpha: 0.07,
                ),
                builder: (_) => const AppLoadingDialog(),
              );
              try {
                await widget.onConvert();
              } finally {
                if (context.mounted) {
                  Navigator.of(context, rootNavigator: true).pop();
                }
              }
            },
          ),
    
       
        ],
      ),
    );
  }
}
