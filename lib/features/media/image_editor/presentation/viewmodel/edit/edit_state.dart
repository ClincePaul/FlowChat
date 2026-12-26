import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';

class EditState {
  final List<EditPresetEntity> presets;

  /// LIVE preview while dragging sliders
  final EditPresetEntity? previewPreset;

  /// Permanent committed history
  final List<EditPresetEntity> history;

  final List<EditToolEntity> tools;

  final EditToolEntity? selectedTool;

  final int currentIndex;

  final bool showLooks;

  const EditState({
    this.presets = const [],
    this.previewPreset,
    this.history = const [],
    this.tools = const [],
    this.selectedTool,
    this.currentIndex = -1,
    this.showLooks = true,
  });

  /// =========================
  /// CURRENT PRESET
  /// =========================

  EditPresetEntity? get currentPreset {
    /// show live preview first
    if (previewPreset != null) {
      return previewPreset;
    }

    /// fallback to history
    if (currentIndex < 0 || currentIndex >= history.length) {
      return null;
    }

    return history[currentIndex];
  }

  /// =========================
  /// COPY WITH
  /// =========================

  EditState copyWith({
    List<EditPresetEntity>? presets,
    EditPresetEntity? previewPreset,
    List<EditPresetEntity>? history,
    List<EditToolEntity>? tools,
    EditToolEntity? selectedTool,
    int? currentIndex,
    bool? showLooks,
  }) {
    return EditState(
      presets: presets ?? this.presets,

      previewPreset: previewPreset,

      history: history ?? this.history,

      tools: tools ?? this.tools,

      selectedTool: selectedTool ?? this.selectedTool,

      currentIndex: currentIndex ?? this.currentIndex,

      showLooks: showLooks ?? this.showLooks,
    );
  }
}


