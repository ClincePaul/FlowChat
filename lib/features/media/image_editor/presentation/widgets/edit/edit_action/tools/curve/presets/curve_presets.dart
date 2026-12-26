import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/presets/curve_preset_preview.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CurvePresetsGrid extends StatelessWidget {
  final List<CurvePresetEntity> presets;

  /// Preset that currently matches the curve state.
  final CurvePresetEntity? selectedPreset;

  final ValueChanged<CurvePresetEntity> onPresetSelected;

  const CurvePresetsGrid({
    super.key,
    required this.presets,
    required this.selectedPreset,
    required this.onPresetSelected,
  });

@override
Widget build(BuildContext context) {
  final theme = Theme.of(context);

  return ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: EdgeInsets.zero,
    physics: const BouncingScrollPhysics(),
    itemCount: presets.length,
    separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
    itemBuilder: (context, index) {
      final preset = presets[index];
      final isSelected = selectedPreset?.name == preset.name;

      return GestureDetector(
        onTap: () {
          if (isSelected) return;
          onPresetSelected(preset);
        },
        child: Container(
          width: 95,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.selection.withValues(alpha: 0.15) : AppThemeColors.screenBgColor(context),
            border: Border.all(
              color: isSelected
                  ? Colors.blue
                  : AppThemeColors.borderColor(context),
              width:0.5,
            ),
            borderRadius: BorderRadius.circular(AppRadius.xxs),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: AppSpacing.xs,right: AppSpacing.xs,top: AppSpacing.xs-1, ),
                child: Row(
                  children: [
                    SizedBox(
                      height: 25,
                      width: 25,
                      child: CurvePresetPreview(
                        preset: preset,
                        theme: theme,
                      ),
                    ),

                    const SizedBox(width: AppSpacing.xxs),

                    Expanded(
                      flex: 2,
                      child: Text(
                        tr(context, preset.name),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.w500
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              if (isSelected)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(AppRadius.xxs),
                      ),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: AppIconSize.iconXs,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}

}
