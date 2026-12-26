import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_cut_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadein_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadeout_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_merge_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_mute_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_reverse_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_speed_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_trim_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_volume_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioEditorCoordinator {
  //caled after discard function
  static Future<void> resetCurrentTool(WidgetRef ref) async {
    final audioEditorState = ref.read(audioEditorViewModelProvider);
    final currentToolId = audioEditorState.selectedToolId;

    if (currentToolId == null) {
      return;
    }

    final AudioEditToolType? toolType = currentToolId.audioEditToolType;

    if (toolType == null) {
      return;
    }

    switch (toolType) {
      case AudioEditToolType.mute:
        await ref.read(muteViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.trim:
        await ref.read(trimViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.cut:
        await ref.read(cutViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.reverse:
        await ref.read(reverseViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.volume:
        await ref.read(volumeViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.fadeIn:
        await ref.read(fadeInViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.fadeOut:
        await ref.read(fadeOutViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.speed:
        await ref.read(speedViewModelProvider.notifier).cancelAll();
        break;

      case AudioEditToolType.merge:
      await ref.read(mergeViewModelProvider.notifier).cancelAll();
        break;
    }
  }

  //caled after save function
  static void resetCurrentToolState(WidgetRef ref) {
    final audioEditorState = ref.read(audioEditorViewModelProvider);
    final currentToolId = audioEditorState.selectedToolId;

    if (currentToolId == null) return;

    final AudioEditToolType? toolType = currentToolId.audioEditToolType;

    if (toolType == null) return;

    switch (toolType) {
      case AudioEditToolType.mute:
        ref.read(muteViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.trim:
        ref.read(trimViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.cut:
        ref.read(cutViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.reverse:
        ref.read(reverseViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.volume:
        ref.read(volumeViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.fadeIn:
        ref.read(fadeInViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.fadeOut:
        ref.read(fadeOutViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.speed:
        ref.read(speedViewModelProvider.notifier).reset();
        break;

      case AudioEditToolType.merge:
      ref.read(mergeViewModelProvider.notifier).reset();
        break;
    }
  }

  //thsi si for blocking teh cursor while mute is applied or other tools applined and red overlay remove sok
  static bool isCurrentToolApplied(WidgetRef ref) {
    final audioEditorState = ref.read(audioEditorViewModelProvider);
    final toolType = audioEditorState.selectedToolId?.audioEditToolType;

    switch (toolType) {
      case AudioEditToolType.mute:
        return !ref.read(muteViewModelProvider).isMuted;

      case AudioEditToolType.trim:
        return !ref.read(trimViewModelProvider).isTrimmed;

      case AudioEditToolType.cut:
        return !ref.read(cutViewModelProvider).isCut;

      case AudioEditToolType.reverse:
        return !ref.read(reverseViewModelProvider).isReversed;

      case AudioEditToolType.volume:
        return !ref.read(volumeViewModelProvider).isVolumeChanged;

      case AudioEditToolType.fadeIn:
        return !ref.read(fadeInViewModelProvider).isFaded;

      case AudioEditToolType.fadeOut:
        return !ref.read(fadeOutViewModelProvider).isFaded;

      case AudioEditToolType.speed:
        return !ref.read(speedViewModelProvider).isSpeedChanged;

      default:
        return false;
    }
  }
}
