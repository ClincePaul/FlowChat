import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flutter/material.dart';

class DrawStroke {
  final DrawingToolType tool;
  final Color color;
  final double thickness;
  final List<Offset> points;
  final Offset? startPoint;
  final Offset? endPoint;
  final DrawingShape shape;

  const DrawStroke({
    required this.tool,
    required this.color,
    required this.thickness,
    required this.points,
    this.startPoint,
    this.endPoint,
    this.shape = DrawingShape.none,
  });

  DrawStroke copyWith({
    DrawingToolType? tool,
    Color? color,
    double? thickness,
    List<Offset>? points,
    DrawingShape? shape,
    Offset? startPoint,
    Offset? endPoint,
  }) {
    return DrawStroke(
      tool: tool ?? this.tool,
      color: color ?? this.color,
      thickness: thickness ?? this.thickness,
      points: points ?? this.points,
      startPoint: startPoint ?? this.startPoint,
      endPoint: endPoint ?? this.endPoint,
      shape: shape ?? this.shape,
    );
  }
}
