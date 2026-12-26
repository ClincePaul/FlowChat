import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const ColorCircle({
    super.key,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLightColor = color.computeLuminance() > 0.5;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.xs),
          border: Border.all(
            color: AppThemeColors.borderColor(context),
            width: 0.5,
          ),
        ),
        child: isSelected
            ? Center(
                child: Icon(
                  Icons.check,
                  color: isLightColor ? Colors.black : Colors.white,
                  size: 18,
                  shadows: [
                    Shadow(
                      color: isLightColor ? Colors.white54 : Colors.black54,
                      blurRadius: 2,
                    ),
                  ],
                ),
              )
            : null,
      ),
    );
  }
}
