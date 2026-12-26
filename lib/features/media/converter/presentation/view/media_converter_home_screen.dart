import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_overlay/warning_overlay.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/placeholder/media_conversion_placeholder.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/media_cleanup_coordinator.dart';
import 'package:flowchat/features/media/converter/presentation/widgets/converter_header/converter_appbar.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaConverterScreen extends ConsumerStatefulWidget {
  final String filePath;
  final String fileName;
  final MediaConversionType conversionType;

  const MediaConverterScreen({
    super.key,
    required this.filePath,
    required this.fileName,
    required this.conversionType,
  });

  @override
  ConsumerState<MediaConverterScreen> createState() =>
      _MediaConverterScreenState();
}

class _MediaConverterScreenState extends ConsumerState<MediaConverterScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref
          .read(mediaInfoViewModelProvider.notifier)
          .loadMediaInfo(
            fileName: widget.fileName,
            filePath: widget.filePath,
            conversionType: widget.conversionType,
            isOriginal: true,
          );
    });

    if (widget.conversionType == MediaConversionType.document) {
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;

        WarningOverlay.show(
          context,
          message: tr(
            context,
            'Document conversion may affect the original formatting, including bold text, headings, and other layout details.',
          ),
          icon:  Icons.swipe_right_alt_outlined,
        );
      });
    }
  }

  Future<void> _handleBack() async {
    final mediaInfo = ref.read(mediaInfoViewModelProvider);

    if (mediaInfo.isFileConverted) {
      AppWarningDialog.show(
        context: context,
        title: tr(context, "unsaved_title"),
        message: tr(context, 'file_converter_warning_message_one'),
        acceptText: tr(context, 'got_it'),
        onDecline: () async {
          await ref
              .read(mediaCleanupCoordinatorProvider)
              .cleanup(
                type: widget.conversionType,
                originalPath: widget.filePath,
              );

          if (!mounted) return;
          Navigator.of(context).pop();
        },
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = AppThemeColors.collectionScreenBgColor(context);
    final cardColor = AppThemeColors.cardColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    final mediaInfo = ref.watch(mediaInfoViewModelProvider);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleBack();
      },
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: ConverterAppBar(
          conversionType: widget.conversionType,
          backgroundColor: bgColor,
          fileName: mediaInfo.fileName.isNotEmpty
              ? mediaInfo.fileName
              : widget.fileName,
          onBack: _handleBack,
        ),
        body: Builder(
          builder: (context) {
            if (mediaInfo.hasError) {
              return EmptyState(
                errorimage: AppAssets.errorState,
                title: tr(context, 'file_info_unavailable_title'),
                description: tr(context, 'file_info_unavailable_description'),
                titleFontSize: 12.5,
                descriptionFontSize: 11,
              );
            }

            return MediaConversionViewPlaceholder(
              conversionType: widget.conversionType,
              cardColor: cardColor,
              iconColor: iconColor,
              screenBgColor: bgColor,
              originalPath: widget.filePath,
              originalFileName: widget.fileName,
            );
          },
        ),
      ),
    );
  }
}
