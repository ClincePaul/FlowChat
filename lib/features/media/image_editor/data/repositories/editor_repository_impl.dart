import 'package:flowchat/features/media/image_editor/data/datasources/curve/edit_curve_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/crop/edit_crop_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/edit_looks_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/edit_tools_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';
import 'package:flowchat/features/media/image_editor/domain/repositories/editor_repository.dart';

class MediaEditorRepositoryImpl implements MediaEditorRepository {
  final EditPresetsLocalDataSource localDataSource;
  final EditToolsLocalDataSource toolsLocalDataSource;
  final CurvePresetsLocalDataSource curvePresetsLocalDataSource;
  final CropPresetsLocalDataSource cropPresetsLocalDataSource;

  MediaEditorRepositoryImpl(
    this.localDataSource,
    this.toolsLocalDataSource,
    this.curvePresetsLocalDataSource,
    this.cropPresetsLocalDataSource,
  );

  @override
  List<EditPresetEntity> getEditPresets() {
    return localDataSource.getPresets();
  }

  @override
  List<EditToolEntity> getTools() {
    return toolsLocalDataSource.getTools();
  }

  @override
  List<CurvePresetEntity> getCurvePresets() {
    return curvePresetsLocalDataSource.getPresets();
  }

  @override
  List<CropPresetEntity> getCropPresets() {
    return cropPresetsLocalDataSource.getPresets();
  }
}
