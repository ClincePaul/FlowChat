import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_action.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'edit_state.dart';

class EditViewModel extends Notifier<EditState> {
  static const int _maxHistory = 50;

  int? _sessionStartIndex;
  @override
  EditState build() {
    final presets = ref.read(getEditPresetsUseCaseProvider)();
    final tools = ref.read(getEditToolsUseCaseProvider)();
    final original = presets.first;

    return EditState(
      presets: presets,
      tools: tools,
      history: [original],
      currentIndex: 0,
      showLooks: true,
    );
  }

  void openLooks() {
    state = state.copyWith(showLooks: true, selectedTool: null);
  }

  void selectPreset(EditPresetEntity preset) {
    final currentPreset = state.currentPreset;

    if (currentPreset?.id == preset.id) {
      return;
    }
 _sessionStartIndex ??= state.currentIndex;
    final newHistory = List<EditPresetEntity>.from(state.history);

    /// remove forward history if user edited after undo
    if (state.currentIndex < newHistory.length - 1) {
      newHistory.removeRange(state.currentIndex + 1, newHistory.length);
    }

    newHistory.add(preset);

    if (newHistory.length > _maxHistory) {
      final overflow = newHistory.length - _maxHistory;

      /// remove only editable history, NOT original
      newHistory.removeRange(1, 1 + overflow);
    }

    state = state.copyWith(
      history: newHistory,
      currentIndex: newHistory.length - 1,
    );
    ref.read(historyViewModelProvider.notifier).push(HistoryActionType.filter);
  }

  void selectTool(EditToolEntity tool) {
    state = state.copyWith(selectedTool: tool, showLooks: false);
  }

  void clearSelectedTool() {
    state = state.copyWith(selectedTool: null);
  }

  void undo() {
    if (state.currentIndex <= 0) return;

    state = state.copyWith(currentIndex: state.currentIndex - 1);
  }

  void redo() {
    if (state.currentIndex >= state.history.length - 1) return;

    state = state.copyWith(currentIndex: state.currentIndex + 1);
  }

  void updateTuneValue({
    double? brightness,
    double? contrast,
    double? saturation,
    double? warmth,
    double? fade,
    double? vignette,
  }) {
    final current = state.currentPreset;
    if (current == null) return;

    final updated = current.copyWith(
      brightness: brightness ?? current.brightness,
      contrast: contrast ?? current.contrast,
      saturation: saturation ?? current.saturation,
      warmth: warmth ?? current.warmth,
      fade: fade ?? current.fade,
      vignette: vignette ?? current.vignette,
    );

    state = state.copyWith(previewPreset: updated);
  }

  void commitTuneChanges() {
    final preview = state.previewPreset;

    if (preview == null) return;
_sessionStartIndex ??= state.currentIndex;
    final newHistory = List<EditPresetEntity>.from(state.history);

    if (state.currentIndex < newHistory.length - 1) {
      newHistory.removeRange(state.currentIndex + 1, newHistory.length);
    }

    newHistory.add(preview);

    if (newHistory.length > _maxHistory) {
      final overflow = newHistory.length - _maxHistory;

      /// remove only editable history, NOT original
      newHistory.removeRange(1, 1 + overflow);
    }

    state = state.copyWith(
      history: newHistory,
      currentIndex: newHistory.length - 1,
      previewPreset: null,
    );
    ref.read(historyViewModelProvider.notifier).push(HistoryActionType.filter);
  }

  void reset() {
    state = build();
  }

  void discardChanges() {
    final startIndex = _sessionStartIndex ?? state.currentIndex;

    final newHistory = List<EditPresetEntity>.from(state.history);
    if (startIndex < newHistory.length - 1) {
      newHistory.removeRange(startIndex + 1, newHistory.length);
    }

    state = state.copyWith(
      history: newHistory,
      currentIndex: startIndex,
      previewPreset: null,
    );

    _sessionStartIndex = null;
  }
}
