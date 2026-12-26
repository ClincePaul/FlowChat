import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/providers/audio/audio_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/media_info_state.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/file_info_summary_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/format_selector_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/media_converter_view.dart';
import 'package:flowchat/features/media/converter/utls/audio_format_id_finder_utils.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

class AudioPlaceholder extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String originalPath;
  final String originalFileName;
  final MediaInfoState mediaInfoState;
  const AudioPlaceholder({
    super.key,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    required this.originalPath,
    required this.originalFileName,
    required this.mediaInfoState,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioFormatState = ref.watch(audioFormatViewModelProvider);
    final audioFormats = ref.watch(audioFormatProvider);
    final currentFormatId = getAudioFormatId(
      mediaInfoState.mediaInfoDivOneTxt,
      audioFormats,
    );
    final originalFormatId = getAudioFormatId(
      mediaInfoState.originalTypeTxt,
      audioFormats,
    );
    final selectedId = audioFormatState.selectedFormatId ?? currentFormatId;
    final formatItems = audioFormats
        .map(
          (format) => FormatSelectorItem(
            id: format.id,
            icon: format.icon,
            title: format.name,
            description: format.description,
            iconColor: AppColors.audio,
          ),
        )
        .toList();
    return MediaConverterView(
      cardColor: cardColor,
      iconColor: iconColor,
      screenBgColor: screenBgColor,
      statusText: tr(context, 'audio_input_headroom_ok'),
      statusColor: AppColors.audio,
      statusIcon: Icons.audiotrack_rounded,
      summaryItems: [
        FileInfoSummaryItem(
          icon: Icons.audiotrack_outlined,
          label: tr(context, 'audio_info_type'),
          value: mediaInfoState.mediaInfoDivOneTxt,
        ),
        FileInfoSummaryItem(
          icon: Icons.storage_outlined,
          label: tr(context, 'audio_info_size'),
          value: mediaInfoState.mediaInfoDivTwoTxt,
        ),
        FileInfoSummaryItem(
          icon: Icons.speed_outlined,
          label: tr(context, 'audio_info_duration'),
          value: mediaInfoState.mediaInfoDivThreeTxt,
        ),
      ],
      formats: formatItems,
      selectedFormatId: audioFormatState.selectedFormatId ?? currentFormatId,
      onFormatSelected: (formatId) {
        ref.read(audioFormatViewModelProvider.notifier).selectFormat(formatId);
      },
      onConvert: () async {
        final outputFormatId = selectedId;
        if (outputFormatId == null) return;
        if (outputFormatId == currentFormatId) {
          if (!context.mounted) return;
          AppSoundService.play(AppSound.notification);
          AppStatusBanner.show(
            context: context,
            message: tr(context, 'file_format_already_selected'),
            icon: Icons.info_outline,
            position: AppStatusBannerPosition.top,
          );
          return;
        }
        final outputFormat = audioFormats.firstWhere(
          (format) => format.id == outputFormatId,
        );
        // The file currently shown, if it is a converted copy (not the original).
        final previousConverted = mediaInfoState.filePath != originalPath
            ? mediaInfoState.filePath
            : null;
        // 2. Target is the original's own format -> just go back to the original.
        if (outputFormatId == originalFormatId) {
          if (previousConverted != null) {
            try {
              final f = File(previousConverted);
              if (await f.exists()) await f.delete();
            } catch (_) {}
          }
          await ref
              .read(mediaInfoViewModelProvider.notifier)
              .loadMediaInfo(
                fileName: originalFileName,
                filePath: originalPath,
                conversionType: MediaConversionType.audio,
              );
          if (!context.mounted) return;
          AppSoundService.play(AppSound.notification);
          AppStatusBanner.show(
            context: context,
            message:
                '${tr(context, 'file_original_restored_one')} ${outputFormat.name} ${tr(context, 'file_original_restored_two')}',
            icon: Icons.check_circle_outline,
            position: AppStatusBannerPosition.top,
          );
          return;
        }
        // 3. Normal conversion, always from the ORIGINAL file.
        await ref
            .read(audioFormatViewModelProvider.notifier)
            .convert(
              inputPath: originalPath,
              outputFormat: outputFormat,
              previousOutputPath: previousConverted,
            );

        if (!context.mounted) return;
        final result = ref.read(audioFormatViewModelProvider);
        if (result.errorMessage != null) {
          AppSoundService.play(AppSound.notification);
          AppStatusBanner.show(
            context: context,
            message: result.errorMessage!,
            icon: Icons.error_outline,
            position: AppStatusBannerPosition.top,
          );
          return;
        }
        final newPath = result.convertedFilePath;
        if (newPath == null) return;
        // Same display name, only the extension changes.
        final newFileName =
            '${p.basenameWithoutExtension(originalFileName)}${outputFormat.extension}';
        await ref
            .read(mediaInfoViewModelProvider.notifier)
            .loadMediaInfo(
              fileName: newFileName,
              filePath: newPath,
              conversionType: MediaConversionType.audio,
            );

        if (!context.mounted) return;
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message:
              '${tr(context, 'file_conversion_success')} ${outputFormat.name}',
          icon: Icons.check_circle_outline,
          position: AppStatusBannerPosition.top,
        );
      },
    );
  }
}
