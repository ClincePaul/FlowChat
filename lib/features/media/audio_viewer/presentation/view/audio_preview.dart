import 'dart:math' as math;

import 'package:flowchat/core/state/theme/ui_theme_provider.dart';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/features/media/audio_viewer/presentation/widgets/audio_preview_actions.dart';
import 'package:flowchat/core/widgets/audio/audio_player/audio_player_widget.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/features/media/audio_viewer/presentation/widgets/audio_preview_file_basic_info.dart';
import 'package:flowchat/features/media/audio_viewer/utils/audio_edit_temp_copy_service.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioPreview extends ConsumerStatefulWidget {
  final String filePath;
  final String fileName;
  final String date;
  final bool isFromCollectionScreen;
  final VoidCallback onDeleteClicked;

  const AudioPreview({
    super.key,
    required this.date,
    required this.filePath,
    required this.fileName,
    required this.isFromCollectionScreen,
    required this.onDeleteClicked,
  });

  @override
  ConsumerState<AudioPreview> createState() => _AudioPreviewState();
}

class _AudioPreviewState extends ConsumerState<AudioPreview> {
  Future<void> Function()? _stopAudio;
  bool isAudioEdited = false;
  String? editedFilePath;

  Future<void> _stopAudioIfPlaying() async {
    await _stopAudio?.call();
  }

  Future<void> _closeAudioPreview() async {
    const tempCopyService = AudioEditTempCopyService();
    final tempFilePath = editedFilePath;
    if (tempFilePath != null && tempFilePath != widget.filePath) {
      await tempCopyService.deleteCopy(tempFilePath);
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = AppThemeColors.cardColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _closeAudioPreview();
      },
      child: SizedBox(
        height: isAudioEdited ? 248 : 218,
        child: AppBottomSheet(
          borderRadius: AppRadius.xl,
          bgColor: AppThemeColors.collectionScreenBgColor(context),
          child: Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.xxs,
              right: AppSpacing.xxs,
              top: AppSpacing.smPlus,
              bottom: AppSpacing.xxs,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const BottomSheetDragHandle(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shapeButton(
                      context,
                      Icons.audiotrack_rounded,
                      isSelected: false,

                      iconPadding: AppSpacing.xxs,
                      buttonColorValue: buttonColor,
                      iconColorValue: AppColors.audio,
                      size: AppIconSize.iconLg,
                    ),

                    const SizedBox(width: AppSpacing.s),
                    Expanded(
                      child: Text(
                        widget.fileName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(width: AppSpacing.smPlus),

                    Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(math.pi),
                      child: shapeButton(
                        context,
                        Icons.reply_all_outlined,
                        isSelected: false,
                        onTap: () async {
                          //pending_work
                          _stopAudioIfPlaying();
                        },
                        iconPadding: AppSpacing.s,
                        size: AppIconSize.iconMd,
                        buttonColorValue: buttonColor,
                        iconColorValue: iconColor,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),

               
                     shapeButton(
                  context,
                  Icons.file_download_outlined,
                  isSelected: false,
                  size: AppIconSize.iconMd,
                  onTap: () async {
                    _stopAudioIfPlaying();
                    await SaveFileLocallyService.saveFileLocally(
                      context: context,
                      fileName: widget.fileName,
                      filePath: editedFilePath ?? widget.filePath,
                    );
                  },
                  iconPadding: AppSpacing.s,
                  buttonColorValue: buttonColor,
                  iconColorValue: iconColor,
                ),
                    const SizedBox(width: AppSpacing.sm),
                    shapeButton(
                      context,
                      Icons.close,
                      isSelected: false,
                      onTap: _closeAudioPreview,
                      iconPadding: AppSpacing.s,
                      size: AppIconSize.iconMd,
                      buttonColorValue: buttonColor,
                      iconColorValue: iconColor,
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),

                Row(
                  children: [
                    Expanded(
                      child: VoiceMessagePlayer(
                        key: ValueKey(editedFilePath ?? widget.filePath),
                        filePath: editedFilePath ?? widget.filePath,
                        autoPlay: true,
                        backgroundColor: AppThemeColors.cardColor(context),
                        onStopReady: (stop) {
                          _stopAudio = stop;
                        },
                      ),
                    ),

                    if (widget.isFromCollectionScreen == false) ...[
                      const SizedBox(width: AppSpacing.sm),
                      SizedBox(
                        height: 44,
                        width: 45,
                        child: shapeButton(
                          context,
                          Icons.send,
                          isSelected: false,
                          size: AppIconSize.iconXl,
                          onTap: () async {
                            //pending_work
                          },
                          iconPadding: AppSpacing.s,
                          buttonColorValue: ref.watch(uiThemeProvider),
                          iconColorValue: Colors.white,
                          borderRadius: AppRadius.xsPlus,
                        ),
                      ),
                    ],
                  ],
                ),

                AudioPreviewFileInfo(
                  filePath: editedFilePath ?? widget.filePath,
                  date: widget.date,
                  isAudioEdited: isAudioEdited,
                  iconColor: iconColor,
                ),

                const Spacer(),

                AudioPreviewActions(
                  buttonColor: buttonColor,
                  iconColor: iconColor,
                  fileName: widget.fileName,
                  filePath: widget.filePath,
                  isFromCollectionScreen: widget.isFromCollectionScreen,
                  onStopPlayer: () {
                    _stopAudioIfPlaying();
                  },
                  onEditStatusChanged: (result) {
                    setState(() {
                      isAudioEdited = result.isEdited;
                      editedFilePath = result.filePath;
                    });
                  },
                  onDeleteClicked: () {
                    widget.onDeleteClicked();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
