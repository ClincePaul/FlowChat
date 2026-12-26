import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/providers/document/doc_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/media_info_state.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/file_info_summary_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/format_selector_item.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_body/media_converter_view.dart';
import 'package:flowchat/features/media/converter/utls/doc_format_id_finder_utils.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

class DocumentPlaceholder extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String originalPath;
  final String originalFileName;
  final MediaInfoState mediaInfoState;
  const DocumentPlaceholder({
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
    final docState = ref.watch(documentFormatViewModelProvider);
    final docFormats = ref.watch(documentFormatProvider);
    // final currentFormatId = getDocumentFormatId(
    //   mediaInfoState.mediaInfoDivOneTxt,
    //   docFormats,
    // );
    // final originalFormatId = getDocumentFormatId(
    //   mediaInfoState.originalTypeTxt,
    //   docFormats,
    // );
        final currentFormatId = getDocumentFormatId(
          p.extension(mediaInfoState.filePath),
          docFormats,
        ) ??
        getDocumentFormatId(mediaInfoState.mediaInfoDivOneTxt, docFormats);

    final originalFormatId = getDocumentFormatId(
          p.extension(originalPath),
          docFormats,
        ) ??
        getDocumentFormatId(mediaInfoState.originalTypeTxt, docFormats);
    final selectedId = docState.selectedFormatId ?? currentFormatId;

    final formatItems = docFormats
        .map(
          (format) => FormatSelectorItem(
            id: format.id,
            icon: format.icon,
            title: format.name,
            description: format.description,
            iconColor: AppColors.document, // add this color (see notes)
          ),
        )
        .toList();

    return MediaConverterView(
      cardColor: cardColor,
      iconColor: iconColor,
      screenBgColor: screenBgColor,
      statusText: tr(context, 'document_input_ok'),
      statusColor: AppColors.document,
      statusIcon: Icons.description_rounded,
      summaryItems: [
         FileInfoSummaryItem(
          icon: Icons.description_outlined,
          label: tr(context, 'document_info_type'),
          value: mediaInfoState.mediaInfoDivOneTxt,
        ),
        FileInfoSummaryItem(
          icon: Icons.storage_outlined,
          label: tr(context, 'document_info_size'),
          value: mediaInfoState.mediaInfoDivTwoTxt,
        ),
         FileInfoSummaryItem(
          icon: Icons.notes_outlined,
          label: tr(context, 'document_info_category'),
          value:mediaInfoState.mediaInfoDivThreeTxt,
        ),
      ],
      formats: formatItems,
      selectedFormatId: selectedId,
      onFormatSelected: (formatId) {
        ref.read(documentFormatViewModelProvider.notifier).selectFormat(formatId);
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

        final outputFormat =
            docFormats.firstWhere((format) => format.id == outputFormatId);

        final previousConverted = mediaInfoState.filePath != originalPath
            ? mediaInfoState.filePath
            : null;

        // Target is the original's own format -> restore the original.
        if (outputFormatId == originalFormatId) {
          if (previousConverted != null) {
            try {
              final f = File(previousConverted);
              if (await f.exists()) await f.delete();
            } catch (_) {}
          }
          await ref.read(mediaInfoViewModelProvider.notifier).loadMediaInfo(
                fileName: originalFileName,
                filePath: originalPath,
                conversionType: MediaConversionType.document,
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

        // Normal conversion, always from the ORIGINAL file.
        await ref.read(documentFormatViewModelProvider.notifier).convert(
              inputPath: originalPath,
              outputFormat: outputFormat,
              previousOutputPath: previousConverted,
            );

        if (!context.mounted) return;
        final result = ref.read(documentFormatViewModelProvider);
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

        final newFileName =
            '${p.basenameWithoutExtension(originalFileName)}${outputFormat.extension}';
        await ref.read(mediaInfoViewModelProvider.notifier).loadMediaInfo(
              fileName: newFileName,
              filePath: newPath,
              conversionType: MediaConversionType.document,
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