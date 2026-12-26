import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class ProfilePictureOptionOverlay extends StatelessWidget {
  final File imageFile;
  final VoidCallback onUpdate;

  const ProfilePictureOptionOverlay({
    super.key,
    required this.imageFile,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppThemeColors.appBottomSheetBgColor(context),
      borderRadius: BorderRadius.circular(AppRadius.sm),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.sm,
          top: AppSpacing.md,
          bottom: AppSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              tr(context, 'set_as_profile_picture'),
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: SizedBox(
                    width: 90,
                    height: 115,
                    child: Image.file(imageFile, fit: BoxFit.cover),
                  ),
                ),

                const SizedBox(width: AppSpacing.lg),

                // Message + buttons
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(context, 'profile_picture_update_message'),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.xs),

                      Text(
                        tr(context, 'profile_picture_replace_message'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.4,
                          fontWeight: FontWeight.normal,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.smPlus),

                      // Cancel + Update
                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              text: tr(context, 'profile_picture_cancel'),
                              onPressed: () {
                                Navigator.of(context).pop(false);
                              },
                              backgroundColor: Colors.transparent,
                              textStyle: theme.textTheme.bodySmall?.copyWith(
                                height: 1.4,
                                fontWeight: FontWeight.normal,
                              ),
                              borderColor:
                                  AppThemeColors.borderColor(
                                    context,
                                  ),
                              height: 32,
                            ),
                          ),

                          const SizedBox(width: AppSpacing.sm),

                          Expanded(
                            child: PrimaryButton(
                              text: tr(context, 'profile_picture_update'),
                              onPressed: onUpdate,
                              height: 32,
                              textStyle: theme.textTheme.bodySmall?.copyWith(
                                height: 1.4,
                                fontSize: 13,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
