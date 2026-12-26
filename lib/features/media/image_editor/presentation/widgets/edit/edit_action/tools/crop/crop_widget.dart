import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/media/image_editor/data/datasources/crop/edit_crop_presets_local_data_source.dart';
import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/crop_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/crop/crop_state.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CropWidget extends ConsumerWidget {
  const CropWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cropState = ref.watch(cropViewModelProvider);
    final cropVM = ref.read(cropViewModelProvider.notifier);
    final buttonColor = AppThemeColors.drawToolItemButtonColor(context);

    final buttonIconTextColor = AppThemeColors.actionBUttonIconTextColor(
      context,
    );

    return Padding(
      padding: AppPadding.xs,
      child: SizedBox(
        height: 100,
        width: double.infinity,
        child: Column(
          children: [
            // ==========================================================
            // TOP ACTION ROW
            // ==========================================================
            Row(
              children: [
                SizedBox(
                  width: 55,
                  child: PrimaryButton(
                    height: 28,
                    text: 'Crop',
                    onPressed: () {
                      // Crop implementation
                    },
                    borderRadius: 0,
                    icon: Icons.crop,
                    iconSize: AppIconSize.iconSm,
                    // backgroundColor: buttonColor,
                    backgroundColor:
                        cropState.activeButton == CropActiveButton.crop
                        ? AppColors.selection.withValues(alpha: 0.8)// BLUE when active
                        : buttonColor,
                    iconColor: cropState.activeButton == CropActiveButton.crop
                        ? Colors
                              .white // BLUE when active
                        : buttonIconTextColor,
                    textStyle: Theme.of(context).textTheme.headlineSmall!
                        .copyWith(
                          fontWeight: FontWeight.w500,
                          color: cropState.activeButton == CropActiveButton.crop
                              ? Colors
                                    .white // BLUE when active
                              : buttonIconTextColor,
                          fontSize: 12,
                        ),
                  ),
                ),

                const Spacer(),

                shapeButton(
                  context,
                  Icons.flip,
                  // isSelected: false,
                  isSelected: cropState.activeButton == CropActiveButton.flip,
                  onTap: cropVM.flipHorizontal,
                  iconPadding: AppSpacing.xs,
                ),

                const SizedBox(width: AppSpacing.s),

                shapeButton(
                  context,
                  Icons.rotate_90_degrees_ccw,
                  // isSelected: false,
                  isSelected:
                      cropState.activeButton == CropActiveButton.rotateLeft,
                  onTap: cropVM.rotateCounterClockwise,
                  iconPadding: AppSpacing.xs,
                ),

                const SizedBox(width: AppSpacing.s),

                shapeButton(
                  context,
                  Icons.rotate_90_degrees_cw_outlined,
                  //isSelected: false,
                  isSelected:
                      cropState.activeButton == CropActiveButton.rotateRight,
                  onTap: cropVM.rotateClockwise,
                  iconPadding: AppSpacing.xs,
                ),
              ],
            ),

            // ==========================================================
            // CROP ASPECT RATIO PRESETS
            // ==========================================================
            const SizedBox(height: AppSpacing.s),

            Expanded(
              child: _CropPresetList(
                selectedPreset: cropState.selectedPreset,
                onPresetSelected: cropVM.selectPreset,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CropPresetList extends StatelessWidget {
  final CropPresetEntity? selectedPreset;
  final ValueChanged<CropPresetEntity> onPresetSelected;

  const _CropPresetList({
    required this.selectedPreset,
    required this.onPresetSelected,
  });

  @override
  Widget build(BuildContext context) {
    final presets = const CropPresetsLocalDataSource().getPresets();

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xs,
      ),
      itemCount: presets.length,
      separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xxs),
      itemBuilder: (context, index) {
        final preset = presets[index];

        final isSelected = selectedPreset?.id == preset.id;

        return GestureDetector(
          onTap: () => onPresetSelected(preset),
          child: _CropPresetItem(preset: preset, isSelected: isSelected),
        );
      },
    );
  }
}

class _CropPresetItem extends StatelessWidget {
  final CropPresetEntity preset;
  final bool isSelected;

  const _CropPresetItem({required this.preset, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 48,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ============================================================
          // ASPECT RATIO PREVIEW
          // ============================================================
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            child: _AspectRatioPreview(
              aspectRatio: preset.aspectRatio,
              isSelected: isSelected,
            ),
          ),

          // ============================================================
          // LABEL
          // ============================================================
          Text(
            _getDisplayName(preset),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isSelected? FontWeight.w500 : FontWeight.normal,
              color: isSelected
                  ? AppColors.selection
                  : null
            ),
          ),
        ],
      ),
    );
  }

  String _getDisplayName(CropPresetEntity preset) {
    switch (preset.id) {
      case 'original':
        return 'Original';
      case 'square':
        return '1:1';
      case 'din':
        return 'DIN';
      case '3_2':
        return '3:2';
      case '4_3':
        return '4:3';
      case '5_4':
        return '5:4';
      case '7_5':
        return '7:5';
      case '16_9':
        return '16:9';
      case '2_3':
        return '2:3';
      case '3_4':
        return '3:4';
      case '4_5':
        return '4:5';
      case '5_7':
        return '5:7';
      case '9_16':
        return '9:16';
      default:
        return preset.name;
    }
  }
}

class _AspectRatioPreview extends StatelessWidget {
  final double? aspectRatio;
  final bool isSelected;

  const _AspectRatioPreview({
    required this.aspectRatio,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final borderColor = isSelected
        ? AppColors.selection
        : theme.dividerColor;

    // Original
    if (aspectRatio == null) {
      return Container(
        width: 34,
        height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
        ),
        child: Icon(Icons.crop_free, size: 17, color: borderColor),
      );
    }

    // ================================================================
    // FIT THE ASPECT RATIO INSIDE A 38 x 38 BOX
    // ================================================================

    const maxWidth = 32.0;
    const maxHeight = 33.0;

    double width;
    double height;

    if (aspectRatio! >= 1) {
      width = maxWidth;
      height = width / aspectRatio!;

      if (height > maxHeight) {
        height = maxHeight;
        width = height * aspectRatio!;
      }
    } else {
      height = maxHeight;
      width = height * aspectRatio!;

      if (width > maxWidth) {
        width = maxWidth;
        height = width / aspectRatio!;
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
