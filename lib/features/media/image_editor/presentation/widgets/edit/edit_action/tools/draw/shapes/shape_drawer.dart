import 'package:flowchat/features/media/image_editor/presentation/viewmodel/draw/drawing_state.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flutter/material.dart';

class ShapeDrawer extends StatelessWidget {
  final DrawingShape selectedShape;
  final ValueChanged<DrawingShape> onShapeSelected;

  const ShapeDrawer({
    super.key,
    required this.selectedShape,
    required this.onShapeSelected,
  });

  static const shapes = [
    (DrawingShape.arrow, Icons.call_made),
    (DrawingShape.circle, Icons.circle_outlined),
    (DrawingShape.rectangle, Icons.crop_square),
    (DrawingShape.pentagon, Icons.pentagon_outlined),
    (DrawingShape.triangle, Icons.change_history),
    (DrawingShape.line, Icons.horizontal_rule),
    (DrawingShape.dots, Icons.more_horiz),
  ];

  static const double _cell = 31;
  static const double _gap = 8.5;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 2 cells + 1 gap
      width: _cell * 2 + _gap,
      height: 120,
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: shapes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: _cell,
          crossAxisSpacing: _gap,
          mainAxisSpacing: _gap,
        ),
        itemBuilder: (context, index) {
          final (shape, icon) = shapes[index];

          return shapeButton(
            context,
            icon,
            isSelected: selectedShape == shape,
            onTap: () => onShapeSelected(shape),
          );
        },
      ),
    );
  }
}