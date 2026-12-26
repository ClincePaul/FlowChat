import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class EditToolItem extends StatelessWidget {
  final EditToolEntity tool;
  final VoidCallback onTap;

  const EditToolItem({super.key, required this.tool, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(tool.icon, size: AppIconSize.iconxxl, color: AppThemeColors.editToolItemsIconColor(context)),
            const SizedBox(height: AppSpacing.s),
            Text(
               tr(context, tool.labelKey),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 11.5
              ),
            ),
          ],
        ),
      ),
    );
  }
}
