import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/features/media/shared/image_info/image_information/image_info_body.dart';
import 'package:flowchat/features/media/shared/image_info/model/image_info_state.dart';
import 'package:flowchat/features/media/shared/image_info/service/image_info_service.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class ImageInfoOverlay extends StatefulWidget {
  final File imageFile;

  const ImageInfoOverlay({super.key, required this.imageFile});

  @override
  State<ImageInfoOverlay> createState() => _ImageInfoOverlayState();
}

class _ImageInfoOverlayState extends State<ImageInfoOverlay> {
  late final ImageInfoService _imageService;

  ImageInfoData? _imageInfo;
  bool _loading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _imageService = ImageInfoService(widget.imageFile);
    _loadImageInfo();
  }

  Future<void> _loadImageInfo() async {
    try {
      final result = await _imageService.loadImageInfo();
      if (!mounted) return;
      setState(() {
        _imageInfo = result;
        _loading = false;
        _hasError = result == null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = AppThemeColors.cardColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);

    return Container(
      decoration: BoxDecoration(
        color: AppThemeColors.collectionScreenBgColor(context),
        borderRadius: BorderRadius.circular(AppRadius.smPlus),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.sm,
              right: AppSpacing.sm,
              top: AppSpacing.md,
              bottom: AppSpacing.smPlus,
            ),
            child: BottomSheetHeader(
              buttonColor: buttonColor,
              iconColor: iconColor,
              headingMainTxt: tr(context, 'image_info'),
              headingSubTxt: _imageInfo?.fileName,
              headerIcon: Icons.image_outlined,
            ),
          ),

          Flexible(
            child: ImageInfoBody(
              buttonColor: buttonColor,
              iconColor: iconColor,
              loading: _loading,
              hasError: _hasError,
              imageInfo: _imageInfo,
            ),
          ),
        ],
      ),
    );
  }
}
