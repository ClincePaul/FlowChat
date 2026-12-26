import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/edit_tool_item.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class EditToolsBottomSheet extends ConsumerWidget {
  const EditToolsBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tools = ref.watch(editViewModelProvider.select((s) => s.tools));
    final vm = ref.read(editViewModelProvider.notifier);

    return AppBottomSheet(
      borderRadius: AppRadius.lg,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.s),
            const BottomSheetDragHandle(),

            Padding(
              padding: AppPadding.horizontalxs,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),

                shrinkWrap: true,
                itemCount: tools.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 0,
                  childAspectRatio: 1.06,
                ),

                itemBuilder: (_, index) {
                  final tool = tools[index];

                  return EditToolItem(
                    tool: tool,

                    onTap: () {
                      vm.selectTool(tool);

                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),

      
          ],
        ),
      ),
    );
  }
}
