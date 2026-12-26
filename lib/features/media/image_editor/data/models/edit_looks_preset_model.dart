
import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';

class EditPresetModel extends EditPresetEntity {
  const EditPresetModel({
    required super.id,
    required super.name,
    super.brightness,
    super.contrast,
    super.saturation,
    super.warmth,
    super.fade,
    super.vignette,
  });
  factory EditPresetModel.fromJson(Map<String, dynamic> json) {
    return EditPresetModel(
      id: json['id'],
      name: json['name'],
      brightness: (json['brightness'] ?? 0).toDouble(),
      contrast: (json['contrast'] ?? 1).toDouble(),
      saturation: (json['saturation'] ?? 1).toDouble(),
      warmth: (json['warmth'] ?? 0).toDouble(),
      fade: (json['fade'] ?? 0).toDouble(),
      vignette: (json['vignette'] ?? 0).toDouble(),
    );
  }
 Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brightness': brightness,
      'contrast': contrast,
      'saturation': saturation,
      'warmth': warmth,
      'fade': fade,
      'vignette': vignette,
    };
  }
}