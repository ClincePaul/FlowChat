import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/current_image_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_coordinator.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/image_save_coordinator.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> saveImage(
  BuildContext context,
  WidgetRef ref, {
  bool closeAfterSave = false,
  bool isEdited = false,
}) async {
  final file = await ImageSaveCoordinator.save(context: context, ref: ref);

  if (!context.mounted || file == null) return;

  imageCache.clear();
  imageCache.clearLiveImages();

  ref.read(currentImageProvider.notifier).setImage(file);
  ref.read(currentImageProvider.notifier).setIsEdited(true);

  if (closeAfterSave) {
    final isEdited = ref.read(currentImageProvider)?.isEdited ?? false;
   Navigator.pop(context, (file: file, isEdited: isEdited));
  }
}

Future<void> handleBack(
  BuildContext context,
  WidgetRef ref,
  File currentImage,
) async {
  final historyState = ref.read(historyViewModelProvider);
  final isEdited = ref.read(currentImageProvider)?.isEdited ?? false;
  if (!historyState.canUndo) {
    if (context.mounted) {
    Navigator.pop(context, (file:currentImage, isEdited: isEdited));
    }
    return;
  }
  AppWarningDialog.show(
    context: context,
    title: tr(context, "unsaved_title"),
    message: tr(context, "unsaved_message"),
    acceptText: tr(context, "save"),
    onAccept: () {
      saveImage(context, ref, closeAfterSave: true, isEdited: isEdited );
    },
    onDecline: () {
      HistoryCoordinator.discardCurrentSession(ref);
    Navigator.pop(context, (file:currentImage, isEdited: isEdited));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        EditorCoordinator.reset(ref);
      });
    },
  );
}

Future<void> handleSaveWarning({
  required BuildContext context,
  required WidgetRef ref,
  required File currentImage,
  String? headingText,
  String? message,
  required VoidCallback onDiscard,
  VoidCallback? processBeforeSave,
  required bool closeAfterSave,
}) async {
  final isEdited = ref.read(currentImageProvider)?.isEdited ?? false;
  AppWarningDialog.show(
    context: context,
    title: headingText ?? tr(context, "unsaved_title"),
    message: message ?? tr(context, "unsaved_message"),
    acceptText: tr(context, "save"),
    onAccept: () async {
      await saveImage(context, ref, closeAfterSave: closeAfterSave, isEdited: isEdited );

      if (processBeforeSave != null) {
        await Future.delayed(AppMotion.medium);
        if (!context.mounted) return;
        processBeforeSave.call();
      }
    },
    onDecline: () {
      onDiscard();
    },
  );
}
