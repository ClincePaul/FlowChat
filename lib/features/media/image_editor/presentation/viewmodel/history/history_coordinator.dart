import 'package:flowchat/features/media/image_editor/presentation/providers/crop_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/curve_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/drawing_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/history_provider.dart';
import '../../providers/media_edit_providers.dart';
import 'history_action.dart';

class HistoryCoordinator {
  static void undo(WidgetRef ref) {
    final historyVM = ref.read(historyViewModelProvider.notifier);

    final action = historyVM.undoAction();

    if (action == null) return;

    switch (action.type) {
      case HistoryActionType.filter:
        ref.read(editViewModelProvider.notifier).undo();
        break;

      case HistoryActionType.draw:
        ref.read(drawingViewModelProvider.notifier).undo();
        break;

      case HistoryActionType.curve:
        ref.read(curveViewModelProvider.notifier).undo();
        break;

      case HistoryActionType.crop:
        ref.read(cropViewModelProvider.notifier).undo(action.type);
        break;

      case HistoryActionType.rotate:
        ref.read(cropViewModelProvider.notifier).undo(action.type);
        break;

      case HistoryActionType.flip:
        ref.read(cropViewModelProvider.notifier).undo(action.type);
        break;

      case HistoryActionType.text:
        break;

      case HistoryActionType.sticker:
        break;
    }
  }

  static void redo(WidgetRef ref) {
    final historyVM = ref.read(historyViewModelProvider.notifier);

    final action = historyVM.redoAction();

    if (action == null) return;

    switch (action.type) {
      case HistoryActionType.filter:
        ref.read(editViewModelProvider.notifier).redo();
        break;

      case HistoryActionType.draw:
        ref.read(drawingViewModelProvider.notifier).redo();
        break;

      case HistoryActionType.curve:
        ref.read(curveViewModelProvider.notifier).redo();
        break;

      case HistoryActionType.crop:
        ref.read(cropViewModelProvider.notifier).redo(action.type);
        break;

      case HistoryActionType.rotate:
        ref.read(cropViewModelProvider.notifier).redo(action.type);
        break;

      case HistoryActionType.flip:
        ref.read(cropViewModelProvider.notifier).redo(action.type);
        break;

      case HistoryActionType.text:
        break;

      case HistoryActionType.sticker:
        break;
    }
  }


static void  discardCurrentSession(WidgetRef ref) {
    final historyState = ref.read(historyViewModelProvider);

    switch (historyState.activeSessionType) {
      case HistoryActionType.curve:
        ref.read(curveViewModelProvider.notifier).reset();
        break;

      case HistoryActionType.filter:
      ref.read(editViewModelProvider.notifier).discardChanges();
        break;

      case HistoryActionType.draw:
        ref.read(drawingViewModelProvider.notifier).clearCanvas();
        break;

       case HistoryActionType.crop:
    case HistoryActionType.rotate:
    case HistoryActionType.flip:
      ref.read(cropViewModelProvider.notifier).reset();   // <-- was resetSettings()
      break;

      case HistoryActionType.text:
        // Later
        break;

      case HistoryActionType.sticker:
        // Later
        break;

      case null:
        break;
    }

    ref.read(historyViewModelProvider.notifier).discardSession();
  }


}


class EditorCoordinator {
  static void reset(WidgetRef ref) {
    ref.read(editViewModelProvider.notifier).reset();

    ref.read(drawingViewModelProvider.notifier).clearCanvas();

    ref.read(curveViewModelProvider.notifier).reset();

    ref.read(cropViewModelProvider.notifier).reset();

    ref.read(historyViewModelProvider.notifier).clear();
  }
}
