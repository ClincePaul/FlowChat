
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class WallpaperOption extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const WallpaperOption({super.key, 
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: AppPadding.horizontalsm,
        child: Row(
          children: [
            Icon(
              icon,
              size: AppIconSize.iconXl,
              color: iconColor,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                 style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
              ),
            ),
             Icon(
              Icons.chevron_right,
              size: AppIconSize.iconLg,
              color: iconColor,
            ),
          ],
        ),
      ),
    );
  }
}