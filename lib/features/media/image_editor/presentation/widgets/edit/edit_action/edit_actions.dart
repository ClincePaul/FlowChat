import 'dart:io';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/drawing_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_coordinator.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/export/edit_export_sheet.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/edit_tools_sheet.dart';
import 'package:flowchat/features/media/image_editor/utils/image_save_helper.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditMainOptions extends ConsumerWidget {
  final File imageFile;
  const EditMainOptions({super.key, required this.imageFile});

  Future<void> _handleAction({
    required BuildContext context,
    required WidgetRef ref,
    required VoidCallback onContinue,
  }) async {
    final historyState = ref.read(historyViewModelProvider);

    // ==============================================================
    // NO ACTIVE EDITING SESSION
    // ==============================================================

    if (!historyState.isEditing) {
      onContinue();
      return;
    }

    // ==============================================================
    // SESSION ACTIVE BUT NOTHING LEFT TO UNDO
    //
    // User undid every edit back to zero — there's nothing meaningful
    // to save. Silently discard the (empty) session and continue,
    // no dialog needed.
    // ==============================================================

    if (!historyState.canUndo) {
      HistoryCoordinator.discardCurrentSession(ref);
      onContinue();
      return;
    }

    // ==============================================================
    // ACTIVE EDITING SESSION WITH UNDOABLE CHANGES
    //
    // ALWAYS SHOW SAVE / DISCARD
    // ==============================================================

    handleSaveWarning(
      context: context,
      processBeforeSave: () {
        if (!context.mounted) return;

        onContinue();
      },
      onDiscard: () {
       HistoryCoordinator.discardCurrentSession(ref);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;

          onContinue();
        });
      },
      currentImage: imageFile,
      ref: ref,
      closeAfterSave: false,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drawingVM = ref.read(drawingViewModelProvider.notifier);
    final Color buttonBgColor = AppThemeColors.actionBUttonColor(context);
    final Color buttonIconTextColor = AppThemeColors.actionBUttonIconTextColor(
      context,
    );

    // =========================================================================
    // LOOKS
    // =========================================================================

    void openLooks() {
      drawingVM.resetSettings();
      ref.read(editViewModelProvider.notifier).openLooks();
    }

    // =========================================================================
    // TOOLS
    // =========================================================================

    void openTools() {
      drawingVM.resetSettings();
      showAppBottomSheet(
        context: context,
        child: const SizedBox(
          height:185,
          child: EditToolsBottomSheet(),
        ),
      );
    }

    // =========================================================================
    // EXPORT
    // =========================================================================

    void exportImage() async{
      drawingVM.resetSettings();
       showAppBottomSheet(
        context: context,
        child:  SizedBox(
          height:230,
          child: EditExportBottomSheet(
            buttonColor: buttonBgColor,
            iconColor: buttonIconTextColor,
            imageFile: imageFile,
          ),
        ),
      );
      
    }

    return Row(
      children: [
        // =====================================================================
        // LOOKS
        // =====================================================================
        Expanded(
          child: PrimaryButton(
            text: tr(context, 'edit_looks'),
            onPressed: () {
              HapticUtils.tap();
              _handleAction(context: context, ref: ref, onContinue: openLooks);
            },
            icon: Icons.auto_fix_high,
            borderRadius: 0,
            backgroundColor: buttonBgColor,
            iconColor: buttonIconTextColor,
            textStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500,
              color: buttonIconTextColor,
            ),
            iconTextGap: AppSpacing.xxs,
          ),
        ),

        const SizedBox(width: 0.2),

        // =====================================================================
        // TOOLS
        // =====================================================================
        Expanded(
          child: PrimaryButton(
            text: tr(context, 'edit_tools'),
            onPressed: () {
              HapticUtils.tap();
              _handleAction(context: context, ref: ref, onContinue: openTools);
            },
            borderRadius: 0,
            icon: Icons.construction,
            backgroundColor: buttonBgColor,
            iconColor: buttonIconTextColor,
            textStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500,
              color: buttonIconTextColor,
            ),
            iconTextGap: AppSpacing.xxs,
          ),
        ),

        const SizedBox(width: 0.2),

        // =====================================================================
        // EXPORT
        // =====================================================================
        Expanded(
          child: PrimaryButton(
            text: tr(context, 'edit_export'),
            onPressed: () {
              HapticUtils.tap();
              _handleAction(
                context: context,
                ref: ref,
                onContinue: exportImage,
              );
            },
            borderRadius: 0,
            icon: Icons.file_upload_outlined,
            backgroundColor: buttonBgColor,
            iconColor: buttonIconTextColor,
            textStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.w500,
              color: buttonIconTextColor,
            ),
            iconTextGap: AppSpacing.xxs,
          ),
        ),
      ],
    );
  }

 
}
