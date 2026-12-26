import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/format_selector_item.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class FormatSelector extends StatelessWidget {
  final Color cardColor;
  final Color iconColor;
  final List<FormatSelectorItem> formats;
  final String? selectedFormatId;
  final ValueChanged<String> onFormatSelected;

  const FormatSelector({
    super.key,
    required this.cardColor,
    required this.iconColor,
    required this.formats,
    required this.selectedFormatId,
    required this.onFormatSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              tr(context, 'target_format'),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.normal,
                    fontSize: 11.5,
                  ),
            ),
            Text(
              '${formats.length} ${tr(context,'formats_available')}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.normal,
                    fontSize: 10,
                  ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Expanded(
          child: Container(
            padding: AppPadding.s,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: formats.length,
              separatorBuilder:  (context, index) => _buildDivider(context),
              itemBuilder: (context, index) {
                final format = formats[index];
                final isSelected = selectedFormatId == format.id;
                final formatIconColor = format.iconColor ?? iconColor;

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    onTap: () => onFormatSelected(format.id),
                    child: sectionContent(
                      context,
                      icon: format.icon,
                      title: format.title,
                      value: tr(context,format.description),
                      iconColor: formatIconColor,
                      iconBgColor:
                          formatIconColor.withValues(alpha: 0.08),
                      valueFontSize: 12,
                      verticalgap: AppSpacing.md,
                      valueFontWeight: FontWeight.normal,
                      onActionButtonClicked: () =>
                          onFormatSelected(format.id),
                      actionIcon: isSelected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                      actionIconColor:
                          isSelected ? Colors.blue : iconColor,
                      actionIconSize: AppIconSize.iconLg,
                      titleTextStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      height: 0.5,
      indent: 43,
      thickness: 0.8,
      color: AppThemeColors.appWarningDialogueDividerColor(context),
    );
  }
}