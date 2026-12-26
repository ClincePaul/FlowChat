import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';

class AudioEditorState {
  final bool isPlaying;
  final bool isPreparing;
  final bool isClosing;
  final Duration duration;
  final Duration position;
  final List<AudioEditToolEntity> tools;
  final String? selectedToolId;
  final bool hasUnsavedChanges;
  final AudioToolRange? activeToolRange;
  final bool isLooping;

  const AudioEditorState({
    this.isPlaying = false,
    this.isPreparing = true,
    this.isClosing = false,
    this.duration = Duration.zero,
    this.position = Duration.zero,
    this.tools = const [],
    this.selectedToolId,
    this.hasUnsavedChanges = false,
     this.activeToolRange,
     this.isLooping = false,
  });

  AudioEditorState copyWith({
    bool? isPlaying,
    bool? isPreparing,
    bool? isClosing,
    Duration? duration,
    Duration? position,
    List<AudioEditToolEntity>? tools,
    String? selectedToolId,
    bool clearSelectedTool = false,
    bool? hasUnsavedChanges,
    AudioToolRange? activeToolRange,
    bool clearActiveToolRange = false,
     bool? isLooping,
  }) {
    return AudioEditorState(
      isPlaying: isPlaying ?? this.isPlaying,
      isPreparing: isPreparing ?? this.isPreparing,
      isClosing: isClosing ?? this.isClosing,
      duration: duration ?? this.duration,
      position: position ?? this.position,
      tools: tools ?? this.tools,
      selectedToolId: clearSelectedTool
          ? null
          : selectedToolId ?? this.selectedToolId,
      hasUnsavedChanges:
          hasUnsavedChanges ?? this.hasUnsavedChanges,
           activeToolRange: clearActiveToolRange
          ? null
          : activeToolRange ?? this.activeToolRange,
          isLooping: isLooping ?? this.isLooping,
    );
  }

  AudioEditToolEntity? get selectedTool {
    if (selectedToolId == null) {
      return null;
    }

    for (final tool in tools) {
      if (tool.id == selectedToolId) {
        return tool;
      }
    }

    return null;
  }

  @override
  String toString() {
    return 'AudioEditorState('
        'isPlaying: $isPlaying, '
        'isPreparing: $isPreparing, '
        'isClosing: $isClosing, '
        'duration: $duration, '
        'position: $position, '
        'tools: ${tools.length}, '
        'selectedToolId: $selectedToolId, '
        'hasUnsavedChanges: $hasUnsavedChanges,'
        'isLooping: $isLooping)';
  }
}