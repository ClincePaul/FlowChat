import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class AppBottomSheet extends StatelessWidget {
  final Widget child;
  final double? borderRadius;
  final Color? bgColor;

  const AppBottomSheet({
    super.key, 
    required this.child,
    this.borderRadius,
    this.bgColor
    });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: AppPadding.bottomSheetPadding,
        width: double.infinity,
        decoration: BoxDecoration(
          color: bgColor ?? AppThemeColors.appBottomSheetBgColor(context),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(borderRadius ??  AppRadius.xl),
          ),
        ),
        child: child,
      ),
    );
  }
}
