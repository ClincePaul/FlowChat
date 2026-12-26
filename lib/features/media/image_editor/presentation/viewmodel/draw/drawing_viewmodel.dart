import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_stroke.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawingViewModel extends Notifier<DrawingState> {
  DrawStroke? _activeStroke;
  final List<Offset> _activePoints = [];

  @override
  DrawingState build() {
    return const DrawingState();
  }


  void selectTool(DrawingToolType tool) {
  // Don't allow eraser when there are no drawings.
  if (tool == DrawingToolType.eraser && state.strokes.isEmpty) {
    return;
  }

  if (state.selectedTool == tool) {
    state = state.copyWith(
      selectedTool: DrawingToolType.none,
    );
    return;
  }

  // Eraser cannot have a selected shape.
  if (tool == DrawingToolType.eraser) {
    state = state.copyWith(
      selectedTool: DrawingToolType.eraser,
      selectedShape: DrawingShape.none,
    );
    return;
  }

  state = state.copyWith(
    selectedTool: tool,
  );
}

  void resetSettings() {
    state = DrawingState(
      strokes: state.strokes,
      currentIndex: state.currentIndex,
    );
  }

  void selectColor(Color color) {
    state = state.copyWith(selectedColor: color);
  }

  void updatePenThickness(double value) {
    state = state.copyWith(penThickness: value);
  }

  void updateBrushThickness(double value) {
    state = state.copyWith(brushThickness: value);
  }

  void updateEraserThickness(double value) {
    state = state.copyWith(eraserThickness: value);
  }

  double getCurrentThickness() {
    switch (state.selectedTool) {
      case DrawingToolType.none:
        return state.penThickness;

      case DrawingToolType.pen:
        return state.penThickness;

      case DrawingToolType.brush:
        return state.brushThickness;

      case DrawingToolType.eraser:
        return state.eraserThickness;
    }
  }
 
  void startStroke(Offset point) {
    if (state.selectedTool == DrawingToolType.none) {
      return;
    }

    List<DrawStroke> strokes = List.from(state.strokes);

    if (state.currentIndex < strokes.length) {
      strokes = strokes.sublist(0, state.currentIndex);
    }

    // Shape mode (Circle, Rectangle, Triangle, Line, etc.)
    if (state.selectedShape != DrawingShape.none && state.selectedTool != DrawingToolType.eraser) {
      _activeStroke = DrawStroke(
        tool: state.selectedTool,
        color: state.selectedColor,
        thickness: getCurrentThickness(),
        points: const [],
        shape: state.selectedShape,
        startPoint: point,
        endPoint: point,
      );

      state = state.copyWith(strokes: strokes, currentStroke: _activeStroke);

      return;
    }

    // Freehand mode (Pen / Brush)
    _activePoints
      ..clear()
      ..add(point);

    _activeStroke = DrawStroke(
      tool: state.selectedTool,
      color: state.selectedColor,
      thickness: getCurrentThickness(),
      points: _activePoints,
      shape: DrawingShape.none,
    );

    state = state.copyWith(strokes: strokes, currentStroke: _activeStroke);
  }
  void addPoint(Offset point) {
    if (_activeStroke == null) return;

    // Shape mode (Circle, Rectangle, Triangle, Arrow, etc.)
    if (_activeStroke!.shape != DrawingShape.none) {
      _activeStroke = _activeStroke!.copyWith(endPoint: point);

      state = state.copyWith(currentStroke: _activeStroke);

      return;
    }

    // Freehand mode (Pen / Brush)
    _activePoints.add(point);

    // Notify UI without copying the list
    state = state.copyWith(currentStroke: _activeStroke);
  }

  void endStroke() {
  if (_activeStroke == null) return;

  // Shape mode (Circle, Rectangle, Triangle, Arrow, etc.)
  if (_activeStroke!.shape != DrawingShape.none) {
    final strokes = List<DrawStroke>.from(state.strokes)
      ..add(_activeStroke!);

    _activeStroke = null;

    state = state.copyWith(
      strokes: strokes,
      currentIndex: strokes.length,
      clearCurrentStroke: true,
    );

    ref.read(historyViewModelProvider.notifier).push(
      HistoryActionType.draw,
    );

    return;
  }

  // Freehand mode (Pen / Brush)
  final strokes = List<DrawStroke>.from(state.strokes)
    ..add(
      DrawStroke(
        tool: _activeStroke!.tool,
        color: _activeStroke!.color,
        thickness: _activeStroke!.thickness,
        points: List.of(_activePoints),
        shape: DrawingShape.none,
      ),
    );

  _activeStroke = null;
  _activePoints.clear();

  state = state.copyWith(
    strokes: strokes,
    currentIndex: strokes.length,
    clearCurrentStroke: true,
  );

  ref.read(historyViewModelProvider.notifier).push(
    HistoryActionType.draw,
  );
}

  void clearCanvas() {
    state = const DrawingState();
  }

  void undo() {
    if (state.currentIndex <= 0) return;

    state = state.copyWith(currentIndex: state.currentIndex - 1);
  }

  void redo() {
    if (state.currentIndex >= state.strokes.length) return;

    state = state.copyWith(currentIndex: state.currentIndex + 1);
  }

  void selectShape(DrawingShape shape) {
     if (state.selectedTool == DrawingToolType.eraser) {
    return;
  }
    state = state.copyWith(
      selectedShape: state.selectedShape == shape ? DrawingShape.none : shape,
    );
  }
}
