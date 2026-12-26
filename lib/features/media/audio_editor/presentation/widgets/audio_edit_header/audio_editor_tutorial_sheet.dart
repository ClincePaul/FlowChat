import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_title.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/core/widgets/info/info_warning_card.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioEditorTutorialSheet extends ConsumerWidget {
  const AudioEditorTutorialSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(audioEditorViewModelProvider);
    final buttonColor = AppThemeColors.imgInfoContainerColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    return AppBottomSheet(
      borderRadius: AppRadius.lg,
      child: Padding(
        padding: AppPadding.xs,
        child: Column(
          children: [
            const BottomSheetDragHandle(),

            BottomSheetHeader(
              buttonColor: buttonColor,
              iconColor: iconColor,
              headingMainTxt: tr(context, 'audio_editor_guide_title'),
              headerIcon: Icons.graphic_eq_rounded,
              headingSubTxt: tr(context, 'audio_editor_guide_subtitle'),
            ),

            const SizedBox(height: AppSpacing.lgPlus),

            Expanded(
              child: ListView(
                children: [
                  _sectionTitle(
                    context: context,
                    title: tr(context, 'audio_editor_guide_how_it_works'),
                    icon: Icons.touch_app_outlined,
                    iconSize: AppIconSize.iconXl,
                  ),
                  const SizedBox(height: AppSpacing.mdPlus),

                  _workflowStep(
                    context,
                    title: tr(context, 'audio_editor_guide_choose_tool_title'),
                    description: tr(
                      context,
                      'audio_editor_guide_choose_tool_description',
                    ),
                    iconColor: iconColor,
                    buttonColor: buttonColor,
                  ),
                  _workflowStep(
                    context,
                    title: tr(context, 'audio_editor_guide_select_audio_title'),
                    description: tr(
                      context,
                      'audio_editor_guide_select_audio_description',
                    ),
                    iconColor: iconColor,
                    buttonColor: buttonColor,
                  ),
                  _workflowStep(
                    context,
                    title: tr(
                      context,
                      'audio_editor_guide_apply_operation_title',
                    ),
                    description: tr(
                      context,
                      'audio_editor_guide_apply_operation_description',
                    ),
                    iconColor: iconColor,
                    buttonColor: buttonColor,
                  ),
                  _workflowStep(
                    context,
                    title: tr(context, 'audio_editor_guide_save_changes_title'),
                    description: tr(
                      context,
                      'audio_editor_guide_save_changes_description',
                    ),
                    iconColor: iconColor,
                    buttonColor: buttonColor,
                    isLast: true,
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  _sectionTitle(
                    context: context,
                    title: tr(context, 'audio_editor_guide_explore_tools'),
                    icon: Icons.tune_rounded,
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  ...state.tools.map(
                    (tool) => sectionContent(
                      context,
                      icon: tool.icon,
                      title: tr(context, tool.labelKey),
                      value: tr(context, tool.description),
                      iconColor: tool.iconColor,
                      iconBgColor: tool.iconColor.withValues(alpha: 0.08),
                      valueFontSize: 12,
                      valueFontWeight: FontWeight.normal,
                      verticalgap: AppSpacing.smPlus,
                      titleTextStyle: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),
                  InfoWarningCard(
                    title: tr(context, 'audio_editor_guide_save_restore_title'),
                    message: tr(
                      context,
                      'audio_editor_guide_save_restore_message',
                    ),
                    backgroundColor: AppColors.warning.withValues(alpha: 0.12),
                    iconBorderColor: AppColors.warning,
                    icon: Icons.lightbulb,
                    iconColor: AppColors.warning,
                    iconSize: AppIconSize.iconMd,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    text: tr(context, 'audio_editor_guide_got_it_button'),
                    onPressed: () => Navigator.of(context).pop(),
                    borderRadius: AppRadius.sm,
                    iconTextGap: AppSpacing.sm,
                    icon: Icons.check_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle({
    required BuildContext context,
    required String title,
    required IconData icon,
    double? iconSize,
  }) {
    return Row(
      children: [
        Icon(icon, size: iconSize ?? AppIconSize.iconLg),
        const SizedBox(width: AppSpacing.xs),
        buildSectionTitle(context, title),
      ],
    );
  }

  static Widget _workflowStep(
    BuildContext context, {
    required String title,
    required String description,
    required Color iconColor,
    required Color buttonColor,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              shapeButton(
                context,
                Icons.swipe_right_alt_outlined,
                isSelected: false,
                onTap: () {},
                iconPadding: AppSpacing.s,
                buttonColorValue: buttonColor,
                iconColorValue: iconColor,
              ),
              if (!isLast)
                Expanded(
                  child: CustomPaint(
                    painter: _DottedLinePainter(
                      color: iconColor.withValues(alpha: 0.4),
                    ),
                    child: const SizedBox(width: 1),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.smPlus),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: isLast
                    ? AppSpacing.xxs
                    : AppSpacing.lgPlus + AppSpacing.xxs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs + 1),
                  Text(
                    description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 12.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final Color color;

  const _DottedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    const dashHeight = 4.0;
    const dashSpace = 3.0;
    final x = size.width / 2;

    for (double y = 0; y < size.height; y += dashHeight + dashSpace) {
      canvas.drawLine(
        Offset(x, y),
        Offset(x, (y + dashHeight).clamp(0.0, size.height)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DottedLinePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
