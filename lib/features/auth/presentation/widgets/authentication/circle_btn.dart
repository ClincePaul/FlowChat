import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flutter/material.dart';

Widget circleButton({required BuildContext context,required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: AppThemeColors.cardColor(context),
      shape: const CircleBorder(),
      elevation: 3,
      shadowColor: Colors.black26,
      child: AppIconButton(
        icon: icon, 
        onTap: onTap,
        size: AppIconSize.iconXl,
        containerSize: 36,
        )
    );
  }