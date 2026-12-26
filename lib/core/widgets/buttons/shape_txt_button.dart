import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

Widget shapeTxtButton({
  required BuildContext context,
  required bool isSelected,
  VoidCallback? onTap,
  double? txtPadding,
  Color? txtBgColor,
  Color? txtColor,
  double? size,
  required String txt,
  double? buttonHeight,
  TextStyle? textStyle,
}) {
  final buttonColor = isSelected
      ? AppColors.selection.withValues(alpha: 0.8)
      : txtBgColor ?? AppThemeColors.drawToolItemButtonColor(context);

  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: buttonHeight,
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      child: Padding(
        padding: EdgeInsets.all(txtPadding ?? 0),
        child: Center(
          child: Text(
            txt,
            style: textStyle ?? Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: txtColor,
            ),
          ),
        ),
      ),
    ),
  );
}
