import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/repositories/editor_repository.dart';

class GetEditPresetsUseCase {
  final MediaEditorRepository repository;

  GetEditPresetsUseCase(this.repository);

  List<EditPresetEntity> call() {
    return repository.getEditPresets();
  }
}