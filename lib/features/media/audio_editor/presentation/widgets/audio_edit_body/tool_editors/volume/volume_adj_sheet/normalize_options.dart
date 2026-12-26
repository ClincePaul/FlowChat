import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildNormalize(
  BuildContext context, {
  required VolumeState state,
  required VolumeViewModel viewModel,
}) {
  return Padding(
    padding: const EdgeInsets.only(
      left: AppSpacing.xs,
      right: AppSpacing.xs,
      top: AppSpacing.sm,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr(context, 'normalize'),
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: AppSpacing.xxs),

        Text(
          tr(context, 'normalize_description'),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
        ),

        const SizedBox(height: AppSpacing.lg),

        PrimaryButton(
          text: tr(context, 'normalize_audio'),
          icon: Icons.auto_fix_high_rounded,
          iconSize: 18,
          height: 38,
          borderRadius: AppRadius.xs,
          backgroundColor: Colors.transparent,
          borderColor: state.isProcessing ?AppColors.audioVolume.withValues(alpha: 0.4)  :  AppColors.audioVolume,
          iconColor: state.isProcessing ?AppColors.audioVolume.withValues(alpha: 0.4)  :  AppColors.audioVolume,
          iconTextGap: AppSpacing.xs,
          textStyle: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: state.isProcessing ?AppColors.audioVolume.withValues(alpha: 0.4)  :  AppColors.audioVolume,),
          onPressed: state.isProcessing
              ? (){}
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
                    await viewModel.normalize();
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
      ],
    ),
  );
}
