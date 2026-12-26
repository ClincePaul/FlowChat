import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class BottomSheetDragHandle extends StatelessWidget {
  const BottomSheetDragHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppThemeColors.audioPlayerInActivelineColor(context),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
    );
  }
}
