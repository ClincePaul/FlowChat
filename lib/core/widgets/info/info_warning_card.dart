import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/theme/App_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class InfoWarningCard extends StatelessWidget {
  final String title;
  final String message;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? textColor;
  final Color? iconBorderColor;
  final TextStyle? titleTextStyle;
  final TextStyle? messageTextStyle;
  final double? iconSize;
  final VoidCallback? onClose;
  const InfoWarningCard({
    super.key,
    required this.title,
    required this.message,
    this.icon,
    this.backgroundColor,
    this.iconColor,
    this.textColor,
    this.iconBorderColor,
    this.titleTextStyle,
    this.messageTextStyle,
    this.iconSize,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = AppThemeColors.informationCardBgColor(context);

    return Container(
      padding: AppPadding.sm,
      decoration: BoxDecoration(
        color: backgroundColor ?? bgColor,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                width: 1.5,
                color: iconBorderColor ?? AppColors.info.withValues(alpha: 0.3),
              ),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: AppPadding.xs,
              child: Icon(
                icon ?? Icons.security,
                size: iconSize ?? AppIconSize.iconHuge,
                color: iconColor ?? AppColors.info,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:
                          titleTextStyle ??
                          theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.5,
                          ),
                    ),
                    const Spacer(),
                    if (onClose != null)
                      AppIconButton(
                        icon: Icons.close,
                        onTap: () {
                          onClose!();
                        },
                        containerSize: 20,
                        size: AppIconSize.iconMd,
                      ),
                  ],
                ),

                const SizedBox(
                  height: AppSpacing.xxs,
                ), // 👈 small spacing between title & message

                Text(
                  message,
                  textWidthBasis: TextWidthBasis.parent,
                  style:
                      messageTextStyle ??
                      theme.textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.5,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
