import 'package:flowchat/features/media/audio_editor/data/datasources/audio_edit_tool_data_source.dart';
import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/domain/repositories/audio_editor_repositorie.dart';


class AudioEditorRepositoryImpl implements AudioEditorRepository {
  final AudioEditToolsLocalDataSource audioEditToolsLocalDataSource;

  AudioEditorRepositoryImpl(this.audioEditToolsLocalDataSource);

  @override
  List<AudioEditToolEntity> getTools() {
    return audioEditToolsLocalDataSource.getTools();
  }
}
