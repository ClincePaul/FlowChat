import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget sectionContent(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String value,
  required Color iconColor,
  Color? iconBgColor,
  VoidCallback? onActionButtonClicked,
  double? valueFontSize,
  FontWeight? valueFontWeight,
  TextStyle? titleTextStyle,
  double? verticalgap,
  IconData? actionIcon,
  double? actionIconSize,
  Color? actionIconColor,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical:  verticalgap ?? AppSpacing.md,horizontal:AppSpacing.xxs ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        shapeButton(
          context,
          icon,
          isSelected: false,
          onTap: () {},
          iconPadding: AppSpacing.s,
          buttonColorValue: iconBgColor ??Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.08),
          iconColorValue: iconColor,
        ),
        const SizedBox(width: AppSpacing.smPlus),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:titleTextStyle ?? Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 10.3,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                value,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: valueFontWeight ?? FontWeight.w500,
                  fontSize:valueFontSize ?? 12.3,
                ),
              ),
            ],
          ),
        ),
        if (onActionButtonClicked != null)
          AppIconButton(
            icon: actionIcon ?? Icons.arrow_forward_ios,
            size: actionIconSize ?? AppIconSize.iconSm,
            containerSize: 30,
            color:actionIconColor ?? AppThemeColors.indStorageActionIconColor(context),
            onTap: () {
              onActionButtonClicked();
            },
          ),
      ],
    ),
  );
}
