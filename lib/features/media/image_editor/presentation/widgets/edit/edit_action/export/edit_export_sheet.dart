import 'dart:io';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/share/share_utils.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/theme/base/app_spacing.dart';


class EditExportBottomSheet extends ConsumerWidget {
  final Color buttonColor;
  final Color iconColor;
  final File imageFile;
  const EditExportBottomSheet({
    super.key,
    required this.buttonColor,
    required this.iconColor,
    required this.imageFile,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBottomSheet(
      borderRadius: AppRadius.md,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.xs),
            const BottomSheetDragHandle(),
            BottomSheetHeader(
              buttonColor: iconColor.withValues(alpha: 0.08),
              iconColor: iconColor,
              headingMainTxt: 'Export',
              headingSubTxt: 'Save or share your edited image',
              headerIcon: Icons.file_upload_outlined,
            ),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.mdPlus),
              child: Column(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    onTap: () async {
                      await SaveFileLocallyService.saveFileLocally(
                        context: context,
                        filePath: imageFile.path,
                        fileName: 'edited_image.png',
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.only(
                        left: AppSpacing.s,
                        right: AppSpacing.s,
                        top: AppSpacing.s,
                        bottom: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 0.5,
                          color: AppThemeColors.borderColor(
                            context,
                          ),
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.xsPlus),
                      ),
                      child: sectionContent(
                        context,
                        icon: Icons.save_alt_rounded,
                        title: 'Save As',
                        value: 'Save the edited image as a new file',
                        iconColor: iconColor,
                        iconBgColor: iconColor.withValues(alpha: 0.08),
                        valueFontSize: 12,
                        verticalgap: AppSpacing.xs,
                        valueFontWeight: FontWeight.normal,
                        titleTextStyle: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.mdPlus),
                  InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    onTap: () async {
                      await ShareUtils.shareImage(imageFile);
                    },
                    child: Container(
                      padding: const EdgeInsets.only(
                        left: AppSpacing.s,
                        right: AppSpacing.s,
                        top: AppSpacing.s,
                        bottom: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 0.5,
                          color: AppThemeColors.borderColor(
                            context,
                          ),
                        ),
                        borderRadius: BorderRadius.circular(AppRadius.xsPlus),
                      ),
                      child: sectionContent(
                        context,
                        icon: Icons.share_outlined,
                        title: 'Share',
                        value: 'Send the edited image to another app',
                        iconColor: iconColor,
                        iconBgColor: iconColor.withValues(alpha: 0.08),
                        valueFontSize: 12,
                        verticalgap: AppSpacing.xs,
                        valueFontWeight: FontWeight.normal,
                        titleTextStyle: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
        ),
      ),
    );
  }
}
