import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';

class CurvePresetModel extends CurvePresetEntity {
  const CurvePresetModel({
    required super.id,
    required super.name,
    required super.red,
    required super.green,
    required super.blue,
    required super.alpha,
  });

  factory CurvePresetModel.fromJson(Map<String, dynamic> json) {
    return CurvePresetModel(
      id: json['id'],
      name: json['name'],
      red: _pointsFromJson(json['red']),
      green: _pointsFromJson(json['green']),
      blue: _pointsFromJson(json['blue']),
      alpha: _pointsFromJson(json['alpha']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'red': _pointsToJson(red),
      'green': _pointsToJson(green),
      'blue': _pointsToJson(blue),
      'alpha': _pointsToJson(alpha),
    };
  }

  static List<CurvePointEntity> _pointsFromJson(
    dynamic value,
  ) {
    if (value is! List) {
      return const [];
    }

    return value.map((point) {
      return CurvePointEntity(
        x: (point['x'] ?? 0).toDouble(),
        y: (point['y'] ?? 0).toDouble(),
      );
    }).toList();
  }

  static List<Map<String, dynamic>> _pointsToJson(
    List<CurvePointEntity> points,
  ) {
    return points.map((point) {
      return {
        'x': point.x,
        'y': point.y,
      };
    }).toList();
  }
}