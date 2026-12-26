import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';

abstract class AudioEditorRepository {
  List<AudioEditToolEntity> getTools();
}