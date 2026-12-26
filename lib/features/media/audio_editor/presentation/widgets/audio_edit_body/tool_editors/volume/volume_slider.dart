import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';

Widget volumeSlider({
  required BuildContext context,
  required double sliderValue,
  required ValueChanged<double>? onVolumeChanged,
  required Color activeColor,
  required Color inActiveColor,
  required String volumePercentage,
  Color? volumeButtonColor,
  Color? volumePercentageTxtColor,
}) {
  return Padding(
    padding: AppPadding.horizontalxs,
    child: Row(
      children: [
        Icon(
          Icons.volume_down_rounded,
          size: AppIconSize.iconXl,
          color:
              volumeButtonColor ??
              AppThemeColors.drawToolShapeIconColor(context),
        ),

        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              overlayShape: SliderComponentShape.noOverlay,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            ),
            child: Slider(
              value: sliderValue.clamp(0.0, 1.0).toDouble(),
              min: 0.0,
              max: 1.0,
              divisions: 20,
              activeColor: activeColor,
              inactiveColor: inActiveColor,
              onChanged: onVolumeChanged,
            ),
          ),
        ),

        SizedBox(
          width: 38,
          child: Text(
            '$volumePercentage%',
            textAlign: TextAlign.end,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.normal,
              color:
                  volumePercentageTxtColor ??
                  AppThemeColors.curveGraphRgbaTextColor(context),
            ),
          ),
        ),
      ],
    ),
  );
}
