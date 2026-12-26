import 'package:flowchat/features/media/image_editor/presentation/widgets/tutorials/tutorial_data.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/tutorials/tutorial_card.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class TutorialBottomSheet extends StatelessWidget {
  const TutorialBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBottomSheet(
      child: Column(
        children: [
          const BottomSheetDragHandle(),

          const SizedBox(height: AppSpacing.xs),

          /// Title
          Padding(
            padding: AppPadding.horizontalxs,
            child: Row(
              children: [
                const Icon(Icons.auto_fix_high,size: AppIconSize.iconXl,),
                const SizedBox(width: AppSpacing.xs,),
                Text(
                  "Editing Tutorial",
                  style: theme.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Expanded(
            child: ListView.builder(
              padding: AppPadding.horizontalxs,
              itemCount: tutorials.length,
              itemBuilder: (context, index) {
                return TutorialCard(item: tutorials[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
