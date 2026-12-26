import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';

class AudioToolRange {
  final Duration start;
  final Duration end;
  final AudioEditToolType toolType;

  const AudioToolRange({
    required this.start,
    required this.end,
    required this.toolType,
  });
}