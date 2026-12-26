import 'dart:io';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/features/media/shared/audio_info/audio_information/audio_info_body.dart';
import 'package:flowchat/features/media/shared/audio_info/model/audio_info_state.dart';
import 'package:flowchat/features/media/shared/audio_info/service/audio_info_service.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AudioInfoOverlay extends StatefulWidget {
  final File audioFile;
  final String? fileName;

  const AudioInfoOverlay({
    super.key,
    required this.audioFile,
    this.fileName,
  });

  @override
  State<AudioInfoOverlay> createState() => _AudioInfoOverlayState();
}

class _AudioInfoOverlayState extends State<AudioInfoOverlay> {
  late final AudioInfoService  _audioService;

  AudioInfoData? _audioInfo;
  bool _loading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();

    _audioService = AudioInfoService(widget.audioFile);
    _loadAudioInfo();
  }

  Future<void> _loadAudioInfo() async {
    try {
      final result = await _audioService.loadAudioInfo();

      if (!mounted) {
        return;
      }

      setState(() {
        _audioInfo = result;
        _loading = false;
        _hasError = result == null;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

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
              bottom: AppSpacing.xs,
            ),
            child: BottomSheetHeader(
              buttonColor: buttonColor,
              iconColor: iconColor,
              headingMainTxt: tr(context, 'audio_info'),
              headingSubTxt: widget.fileName ?? _audioInfo?.fileName,
              headerIcon: Icons.audiotrack_outlined,
            ),
          ),
          Flexible(
            child: AudioInfoBody(
              buttonColor: buttonColor,
              iconColor: iconColor,
              loading: _loading,
              hasError: _hasError,
              audioInfo: _audioInfo,
            ),
          ),
        ],
      ),
    );
  }
}