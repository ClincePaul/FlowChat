import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_volume_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/dynamic_options.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/main_tab_options.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/normalize_options.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/overall_volume.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/stereo_options.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VolumeAdjustmentSheet extends ConsumerStatefulWidget {
  const VolumeAdjustmentSheet({super.key});

  @override
  ConsumerState<VolumeAdjustmentSheet> createState() =>
      _VolumeAdjustmentSheetState();
}

class _VolumeAdjustmentSheetState extends ConsumerState<VolumeAdjustmentSheet> {
  final List<String> _options = const [
    'volume',
    'stereo',
    'dynamics',
    'normalize',
  ];

  String _selectedOption = 'volume';

  @override
  Widget build(BuildContext context) {
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    final buttonColor = AppThemeColors.cardColor(context);

    final volumeState = ref.watch(volumeViewModelProvider);
    final viewModel = ref.read(volumeViewModelProvider.notifier);
    return AppBottomSheet(
      borderRadius: AppRadius.lg,
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.xs),
          const BottomSheetDragHandle(),

          BottomSheetHeader(
            buttonColor: buttonColor,
            iconColor: iconColor,
            headingMainTxt: tr(context, 'volume_adjustment'),
            headingSubTxt: _formatRange(volumeState.start, volumeState.end),
            headerIcon: Icons.volume_up_outlined,
            onClose: () {
              viewModel.reset();
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: AppSpacing.md),

          volumeMainOptions(
            context: context,
            options: _options,
            selectedOption: _selectedOption,
            onOptionTapped: (option) {
              setState(() {
                _selectedOption = option;
              });
            },
          ),

          const SizedBox(height: AppSpacing.md),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: _buildSelectedContent(
                context,
                iconColor: iconColor,
                state: volumeState,
                viewModel: viewModel,
              ),
            ),
          ),

          if (_selectedOption != 'normalize') ...[
            const SizedBox(height: AppSpacing.sm),

            PrimaryButton(
              text: tr(context, 'apply'),
              height: 40,
              borderRadius: AppRadius.sm,
              onPressed: volumeState.isProcessing
                  ? null
                  : () async {
                      HapticUtils.tap();
                      BuildContext? loaderContext;
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        barrierColor: AppColors.loadingBarrierColor.withValues(
                          alpha: 0.07,
                        ),
                        builder: (ctx) {
                          loaderContext = ctx;
                          return const AppLoadingDialog();
                        },
                      );
                      try {
                        await viewModel.apply();
                      } finally {
                        if (loaderContext != null && loaderContext!.mounted) {
                          Navigator.of(loaderContext!).pop();
                        }
                      }
                      if (!context.mounted) {
                        return;
                      }
                      Navigator.pop(context);
                    },
            ),

            const SizedBox(height: AppSpacing.xs),
          ],
        ],
      ),
    );
  }

  Widget _buildSelectedContent(
    BuildContext context, {
    required Color iconColor,
    required VolumeState state,
    required VolumeViewModel viewModel,
  }) {
    switch (_selectedOption) {
      case 'volume':
        return volumeOverallVolume(
          context: context,
          state: state,
          viewModel: viewModel,
        );

      case 'stereo':
        return buildStereo(context, state: state, viewModel: viewModel);

      case 'dynamics':
        return buildDynamics(context, state: state, viewModel: viewModel);

      case 'normalize':
        return buildNormalize(context, state: state, viewModel: viewModel);

      default:
        return const SizedBox.shrink();
    }
  }

  String _formatRange(Duration start, Duration end) {
    return '${formatDurationPrecise(start)} - ${formatDurationPrecise(end)}';
  }
}
