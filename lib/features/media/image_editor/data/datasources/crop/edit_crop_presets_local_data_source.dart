import 'package:flowchat/features/media/image_editor/data/models/crop_preset_model.dart';

class CropPresetsLocalDataSource {
  const CropPresetsLocalDataSource();

  List<CropPresetModel> getPresets() {
    return const [
      CropPresetModel(
        id: 'original',
        name: 'crop_original',
        aspectRatio: null,
      ),
      CropPresetModel(
        id: 'square',
        name: 'crop_square',
        aspectRatio: 1.0,
      ),
      CropPresetModel(
        id: 'din',
        name: 'crop_din',
        aspectRatio: 0.7071, // 1 / sqrt(2)
      ),
      CropPresetModel(
        id: '3_2',
        name: 'crop_3_2',
        aspectRatio: 1.5,
      ),
      CropPresetModel(
        id: '4_3',
        name: 'crop_4_3',
        aspectRatio: 1.3333,
      ),
      CropPresetModel(
        id: '5_4',
        name: 'crop_5_4',
        aspectRatio: 1.25,
      ),
      CropPresetModel(
        id: '7_5',
        name: 'crop_7_5',
        aspectRatio: 1.4,
      ),
      CropPresetModel(
        id: '16_9',
        name: 'crop_16_9',
        aspectRatio: 1.7778,
      ),
      CropPresetModel(
        id: '2_3',
        name: 'crop_2_3',
        aspectRatio: 0.6667,
      ),
      CropPresetModel(
        id: '3_4',
        name: 'crop_3_4',
        aspectRatio: 0.75,
      ),
      CropPresetModel(
        id: '4_5',
        name: 'crop_4_5',
        aspectRatio: 0.8,
      ),
      CropPresetModel(
        id: '5_7',
        name: 'crop_5_7',
        aspectRatio: 0.7143,
      ),
      CropPresetModel(
        id: '9_16',
        name: 'crop_9_16',
        aspectRatio: 0.5625,
      ),
    ];
  }
}
