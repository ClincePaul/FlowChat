import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/repositories/editor_repository.dart';

class GetEditToolsUseCase {
  final MediaEditorRepository repository;

  GetEditToolsUseCase(this.repository);

  List<EditToolEntity> call() {
    return repository.getTools();
  }
}