import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/features/media/compressor/presentation/providers/media_compressor_info_provider.dart';
import 'package:flowchat/features/media/compressor/presentation/widgets/compressor_header/compressor_appbar.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaCompressorScreen extends ConsumerStatefulWidget {
  final String filePath;
  final String fileName;
  final MediaConversionType conversionType;

  const MediaCompressorScreen({
    super.key,
    required this.filePath,
    required this.fileName,
    required this.conversionType,
  });

  @override
  ConsumerState<MediaCompressorScreen> createState() =>
      _MediaCompressorScreenState();
}

class _MediaCompressorScreenState extends ConsumerState<MediaCompressorScreen> {
  @override
  void initState() {
    super.initState();
    // Future.microtask(() {
    //   if (!mounted) return;
    //   ref
    //       .read(mediaInfoViewModelProvider.notifier)
    //       .loadMediaInfo(
    //         fileName: widget.fileName,
    //         filePath: widget.filePath,
    //         conversionType: widget.conversionType,
    //         isOriginal: true,
    //       );
    // });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = AppThemeColors.collectionScreenBgColor(context);
    // final cardColor = AppThemeColors.cardColor(context);
    // final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    final mediaInfo = ref.watch(mediaCompressorInfoViewmodelProvider);
    return Scaffold(
      backgroundColor: bgColor,
      appBar: CompressorAppbar(
        conversionType: widget.conversionType,
        backgroundColor: bgColor,
        fileName: mediaInfo.fileName.isNotEmpty
            ? mediaInfo.fileName
            : widget.fileName,
        onBack: () async {
         

          if (!context.mounted) return;
          Navigator.of(context).pop();
        },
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

          return Container();
          // MediaConverterViewPlaceholder(
          //   conversionType: widget.conversionType,
          //   cardColor: cardColor,
          //   iconColor: iconColor,
          //   screenBgColor: bgColor,
          //   originalPath: widget.filePath,
          //   originalFileName: widget.fileName,
          // );
        },
      ),
    );
  }
}
