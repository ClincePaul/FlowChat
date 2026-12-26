import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';

abstract class MediaEditorRepository {
  List<EditPresetEntity> getEditPresets();
  List<EditToolEntity> getTools();
  List<CurvePresetEntity> getCurvePresets();
  List<CropPresetEntity> getCropPresets();
}