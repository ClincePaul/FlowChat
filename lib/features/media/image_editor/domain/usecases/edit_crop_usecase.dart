import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/repositories/editor_repository.dart';

class GetCropPresetsUseCase {
  final MediaEditorRepository repository;

  GetCropPresetsUseCase(this.repository);

  List<CropPresetEntity> call() {
    return repository.getCropPresets();
  }
}
