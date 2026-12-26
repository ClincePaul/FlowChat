import 'package:flowchat/features/media/image_editor/presentation/providers/drawing_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/colors/color_constants.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/colors/color_palette.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/shapes/shape_drawer.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'draw_tool_item.dart';

class DrawingToolsWidget extends ConsumerWidget {
  const DrawingToolsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drawingState = ref.watch(drawingViewModelProvider);
    final drawingVM = ref.read(drawingViewModelProvider.notifier);

    return Padding(
      padding: AppPadding.xs,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ToolRow(
                      icon: Icons.edit,
                      index: 0,
                      selectedTool:
                          drawingState.selectedTool == DrawingToolType.pen
                          ? 0
                          : -1,
                      label: 'Pen',
                      thickness: drawingState.penThickness,
                      onThicknessChanged: drawingVM.updatePenThickness,
                      onSelected: () =>
                          drawingVM.selectTool(DrawingToolType.pen),
                    ),
                    const SizedBox(height: AppSpacing.smPlus),
                    ToolRow(
                      icon: Icons.brush,
                      index: 1,
                      selectedTool:
                          drawingState.selectedTool == DrawingToolType.brush
                          ? 1
                          : -1,
                      label: 'Brush',
                      thickness: drawingState.brushThickness,
                      onThicknessChanged: drawingVM.updateBrushThickness,
                      onSelected: () =>
                          drawingVM.selectTool(DrawingToolType.brush),
                    ),
                   const SizedBox(height: AppSpacing.smPlus),
                    ToolRow(
                      icon: Icons.auto_fix_off,
                      index: 2,
                      selectedTool:
                          drawingState.selectedTool == DrawingToolType.eraser
                          ? 2
                          : -1,
                      label: 'Eraser',
                      thickness: drawingState.eraserThickness,
                      onThicknessChanged: drawingVM.updateEraserThickness,
                      onSelected: () =>
                          drawingVM.selectTool(DrawingToolType.eraser),
                    ),
                  ],
                ),
              ),
      
              const SizedBox(width: AppSpacing.sm),
      
              ShapeDrawer(
                selectedShape: drawingState.selectedShape,
                onShapeSelected: drawingVM.selectShape,
              ),
            ],
          ),
      
          const SizedBox(height: AppSpacing.smPlus),
      
          /// Colors, single row at the bottom
          ColorPalette(
            colors: ColorConstants.colors,
            selectedColor: drawingState.selectedColor,
            onColorSelected: drawingVM.selectColor,
          ),
          const SizedBox(height: AppSpacing.xxs),
        ],
      ),
    );
  }
}
