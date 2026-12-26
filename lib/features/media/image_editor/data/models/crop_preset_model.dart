import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';

class CropPresetModel extends CropPresetEntity {
  const CropPresetModel({
    required super.id,
    required super.name,
    super.aspectRatio,
  });

  factory CropPresetModel.fromJson(Map<String, dynamic> json) {
    return CropPresetModel(
      id: json['id'],
      name: json['name'],
      aspectRatio: json['aspectRatio'] != null
          ? (json['aspectRatio'] as num).toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'aspectRatio': aspectRatio,
    };
  }
}
