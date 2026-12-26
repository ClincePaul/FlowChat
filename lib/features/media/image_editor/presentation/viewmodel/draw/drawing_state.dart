import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_stroke.dart';
import 'package:flutter/material.dart';

enum DrawingToolType { none, pen, brush, eraser }

enum DrawingShape {
  none,
  arrow,
  circle,
  triangle,
  rectangle,
  pentagon,
  line,
  dots,
}

class DrawingState {
  final DrawingToolType selectedTool;
  final DrawingShape selectedShape;

  final Color selectedColor;

  final double penThickness;
  final double brushThickness;
  final double eraserThickness;

  /// All completed strokes
  final List<DrawStroke> strokes;

  /// Stroke currently being drawn
  final DrawStroke? currentStroke;

  /// Number of visible strokes (undo/redo)
  final int currentIndex;

  const DrawingState({
    this.selectedTool = DrawingToolType.none,
    this.selectedShape = DrawingShape.none,
    this.selectedColor = Colors.black,
    this.penThickness = 8,
    this.brushThickness = 12,
    this.eraserThickness = 20,
    this.strokes = const [],
    this.currentStroke,
    this.currentIndex = 0,
  });

  /// Strokes that should currently be rendered
  List<DrawStroke> get visibleStrokes {
    if (currentIndex <= 0) return const [];

    if (currentIndex >= strokes.length) {
      return strokes;
    }

    return strokes.sublist(0, currentIndex);
  }

  DrawingState copyWith({
    DrawingToolType? selectedTool,
    DrawingShape? selectedShape,
    Color? selectedColor,
    double? penThickness,
    double? brushThickness,
    double? eraserThickness,
    List<DrawStroke>? strokes,
    DrawStroke? currentStroke,
    bool clearCurrentStroke = false,
    int? currentIndex,
  }) {
    return DrawingState(
      selectedTool: selectedTool ?? this.selectedTool,
      selectedShape: selectedShape ?? this.selectedShape,
      selectedColor: selectedColor ?? this.selectedColor,
      penThickness: penThickness ?? this.penThickness,
      brushThickness: brushThickness ?? this.brushThickness,
      eraserThickness: eraserThickness ?? this.eraserThickness,
      strokes: strokes ?? this.strokes,
      currentStroke: clearCurrentStroke
          ? null
          : (currentStroke ?? this.currentStroke),
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}
