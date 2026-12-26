import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

Widget shapeButton(
  BuildContext context,
  IconData icon, {
  required bool isSelected,
  VoidCallback? onTap,
  double? iconPadding,
  Color? buttonColorValue,
  Color? iconColorValue,
  double? size,
  double? borderRadius,
}) {
  final buttonColor = isSelected
      ? AppColors.selection.withValues(alpha: 0.8)
      : buttonColorValue ?? AppThemeColors.drawToolItemButtonColor(context);

  final iconColor = isSelected
      ? Colors.white
      : iconColorValue ?? AppThemeColors.drawToolShapeIconColor(context);

  return GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.xs),
      ),
      child: Padding(
        padding: EdgeInsets.all(iconPadding ?? 0),
        child: Center(
          child: Icon(icon, size:  size ?? AppIconSize.iconLg, color: iconColor),
        ),
      ),
    ),
  );
}
