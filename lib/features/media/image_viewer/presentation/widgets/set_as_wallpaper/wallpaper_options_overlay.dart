import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/set_as_wallpaper/wallpaper_option.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

enum WallpaperTarget { home, lock, both }

class WallpaperOptionsOverlay extends StatelessWidget {
  final File imageFile;
  final ValueChanged<WallpaperTarget> onSelected;

  const WallpaperOptionsOverlay({
    super.key,
    required this.imageFile,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonColor = AppThemeColors.imgInfoContainerColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    return Material(
      color: AppThemeColors.appBottomSheetBgColor(context),
      borderRadius: BorderRadius.circular(AppRadius.sm),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.sm,
          top: AppSpacing.smPlus,
          bottom: AppSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  tr(context,"set_as_wallpaper"),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),

                shapeButton(
                  context,
                  Icons.close,
                  isSelected: false,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  iconPadding: AppSpacing.s,
                  buttonColorValue: buttonColor,
                  iconColorValue: iconColor,
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.smPlus),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Image on the left
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: SizedBox(
                    width: 90,
                    height: 115,
                    child: Image.file(imageFile, fit: BoxFit.cover),
                  ),
                ),

                const SizedBox(width: AppSpacing.lg),

                // Options on the right
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      WallpaperOption(
                        title: tr(context,"wallpaper_home_screen"),
                        icon: Icons.home_outlined,
                        onTap: () {
                          onSelected(WallpaperTarget.home);
                        },
                      ),
                      const SizedBox(height: AppSpacing.lgPlus),
                      WallpaperOption(
                        title: tr(context,"wallpaper_lock_screen"),
                        icon: Icons.lock_outline,
                        onTap: () {
                          onSelected(WallpaperTarget.lock);
                        },
                      ),
                      const SizedBox(height: AppSpacing.lgPlus),
                      WallpaperOption(
                        title:  tr(context,"wallpaper_both"),
                        icon: Icons.phone_android_outlined,
                        onTap: () {
                          onSelected(WallpaperTarget.both);
                        },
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
