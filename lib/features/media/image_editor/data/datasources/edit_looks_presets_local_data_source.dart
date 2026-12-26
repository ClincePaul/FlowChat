import 'package:flowchat/features/media/image_editor/data/models/edit_looks_preset_model.dart';

class EditPresetsLocalDataSource {
  const EditPresetsLocalDataSource();

  List<EditPresetModel> getPresets() {
    return const [
      EditPresetModel(
        id: 'original',
        name: 'preset_original',
      ),
      EditPresetModel(
        id: 'portrait',
        name: 'preset_portrait',
        brightness: -0.02,
        contrast: 1.14,
        saturation: 0.85,
        warmth: 0.04,
        fade: 0.09,
      ),
      EditPresetModel(
        id: 'smooth',
        name: 'preset_smooth',
        brightness: 0.08,
        contrast: 0.85,
        saturation: 0.90,
        warmth: 0.05,
        fade: 0.10,
      ),
      EditPresetModel(
        id: 'pop',
        name: 'preset_pop',
        brightness: 0.05,
        contrast: 1.40,
        saturation: 1.50,
        warmth: 0.05,
      ),
      EditPresetModel(
        id: 'faded_glow',
        name: 'preset_faded_glow',
        brightness: 0.15,
        contrast: 0.75,
        saturation: 0.80,
        fade: 0.25,
        vignette: 0.10,
      ),
      EditPresetModel(
        id: 'morning',
        name: 'preset_morning',
        brightness: 0.10,
        contrast: 0.90,
        saturation: 1.10,
        warmth: 0.25,
      ),
      EditPresetModel(
        id: 'bright',
        name: 'preset_bright',
        brightness: 0.20,
        contrast: 1.80,
        saturation: 1.10,
      ),
      EditPresetModel(
        id: 'cinematic',
        name: 'preset_cinematic',
        brightness: -0.05,
        contrast: 1.20,
        saturation: 0.85,
        warmth: -0.10,
        fade: 0.15,
        vignette: 0.25,
      ),
      EditPresetModel(
        id: 'vibrant',
        name: 'preset_vibrant',
        brightness: 0.10,
        contrast: 1.30,
        saturation: 1.80,
      ),
      EditPresetModel(
        id: 'cool',
        name: 'preset_cool',
        brightness: 0.05,
        contrast: 1.10,
        saturation: 0.90,
        warmth: -0.30,
      ),
      EditPresetModel(
        id: 'push',
        name: 'preset_push',
        brightness: 0.10,
        contrast: 1.60,
        saturation: 0.85,
        vignette: 0.20,
      ),
      EditPresetModel(
        id: 'fine_art',
        name: 'preset_fine_art',
        brightness: 0.10,
        contrast: 1.10,
        saturation: 0.35,
        fade: 0.20,
      ),
      EditPresetModel(
        id: 'bw',
        name: 'preset_bw',
        contrast: 1.30,
        saturation: 0,
      ),
      EditPresetModel(
        id: 'silhouette',
        name: 'preset_silhouette',
        brightness: 0.10,
        contrast: 2.50,
        saturation: 0,
        vignette: 0.20,
      ),
    ];
  }
}