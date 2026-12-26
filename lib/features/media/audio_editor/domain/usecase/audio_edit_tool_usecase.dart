import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/domain/repositories/audio_editor_repositorie.dart';

class GetAudioEditToolsUseCase {
  final AudioEditorRepository repository;

  GetAudioEditToolsUseCase(this.repository);

  List<AudioEditToolEntity> call() {
    return repository.getTools();
  }
}