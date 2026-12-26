import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class ToolRow extends StatelessWidget {
  final IconData icon;
  final int index;
  final int selectedTool;
  final String label;
  final double thickness;
  final ValueChanged<double> onThicknessChanged;
  final VoidCallback onSelected;

  const ToolRow({
    super.key,
    required this.icon,
    required this.index,
    required this.selectedTool,
    required this.label,
    required this.thickness,
    required this.onThicknessChanged,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedTool == index;
    final textTheme = Theme.of(context).textTheme;

    final buttonColor = isSelected
        ? Colors.blue
        : AppThemeColors.drawToolItemButtonColor(context);

    final iconColor = isSelected
        ? Colors.white
        : AppThemeColors.drawToolItemIconColor(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onSelected,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: buttonColor,
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Icon(icon, color: iconColor, size: AppIconSize.iconSm),
          ),

          const SizedBox(width: AppSpacing.xs),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Label (left) and value (right) in the same row
                Padding(
                  padding: AppPadding.horizontalxs,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        label,
                        style: textTheme.bodyMedium!.copyWith(
                          fontWeight:FontWeight.w500,
                          color: isSelected ? Colors.blue : Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        thickness.toStringAsFixed(0),
                        style: textTheme.bodyMedium!.copyWith(
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w500,
                              color: isSelected ? Colors.blue : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Slider with a fixed small height
                SizedBox(
                  height: 17,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 1,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                      overlayShape: SliderComponentShape.noOverlay,
                    ),
                    child: IgnorePointer(
                      ignoring: !isSelected,
                      child: Slider(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        value: thickness,
                        min: 1,
                        max: 40,
                        activeColor:
                            isSelected ? Colors.blue : AppThemeColors.splashScreenTxtColor(context),
                        inactiveColor:AppThemeColors.splashScreenTxtColor(context),
                        onChanged:onThicknessChanged,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}