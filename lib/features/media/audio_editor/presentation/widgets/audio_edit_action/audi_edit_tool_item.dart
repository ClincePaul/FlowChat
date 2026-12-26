import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AudioEditToolItem extends StatelessWidget {
    final Color cardColor;
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final Color iconColor;

  const AudioEditToolItem({
    super.key,
    required this.cardColor,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        isSelected ? AppColors.selection : cardColor;

    final foregroundColor =
        isSelected ? Colors.white : iconColor;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(AppRadius.xs),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xs),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.sm,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(
                icon,
                size: AppIconSize.iconMd,
                color: foregroundColor,
              ),
              const SizedBox(height: AppSpacing.s),
               Text(
                tr(context,title),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.normal,
                  fontSize: 11.5,
                  color: foregroundColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}