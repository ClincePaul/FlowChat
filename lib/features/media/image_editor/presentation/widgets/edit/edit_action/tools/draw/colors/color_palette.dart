import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/colors/color_circle.dart';

class ColorPalette extends StatelessWidget {
  final List<Color> colors;
  final Color selectedColor;
  final ValueChanged<Color> onColorSelected;

  const ColorPalette({
    super.key,
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: colors.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.s),
        itemBuilder: (context, index) {
          final color = colors[index];

          return SizedBox(
            width:  29,
            height: 22,
            child: ColorCircle(
              color: color,
              isSelected: selectedColor == color,
              onTap: () => onColorSelected(color),
            ),
          );
        },
      ),
    );
  }
}