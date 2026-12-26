import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/features/media/audio_viewer/utils/audio_preview_actions_utils.dart';
import 'package:flowchat/features/media/shared/audio_info/utils/audio_file_actions_util.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioPreviewActions extends ConsumerStatefulWidget {
  final String fileName;
  final String filePath;
  final Color buttonColor;
  final Color iconColor;
  final bool isFromCollectionScreen;
  final VoidCallback onStopPlayer;
  final ValueChanged<({bool isEdited, String? filePath})>? onEditStatusChanged;
  final VoidCallback onDeleteClicked;
  const AudioPreviewActions({
    super.key,
    required this.fileName,
    required this.filePath,
    required this.buttonColor,
    required this.iconColor,
    required this.isFromCollectionScreen,
    required this.onStopPlayer,
    this.onEditStatusChanged,
    required this.onDeleteClicked,
  });

  @override
  ConsumerState<AudioPreviewActions> createState() =>
      _AudioPreviewActionsState();
}

class _AudioPreviewActionsState extends ConsumerState<AudioPreviewActions>
    with SingleTickerProviderStateMixin {
  final ScrollController _actionScrollController = ScrollController();
  bool isAudioEdited = false;
  String? editedFilePath;

  @override
  void initState() {
    super.initState();
    _scrollToRightEnd();
  }

  @override
  void dispose() {
    _actionScrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollToRightEnd() async {
    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !_actionScrollController.hasClients) return;
    final position = _actionScrollController.position;
    final target = position.maxScrollExtent;
    if (target <= 0) return;
    await _actionScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          controller: _actionScrollController,
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: 60,
                  child: PrimaryButton(
                    height: 33,
                    text: tr(context, 'menu_info'),
                    onPressed: () async {
                      widget.onStopPlayer();
                      await AudioPreviewActionsUtils.showInfo(
                        context: context,
                        filePath: editedFilePath ?? widget.filePath,
                        fileName: widget.fileName,
                      );
                    },
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 10.5,
                      letterSpacing: 0.5,
                    ),
                    backgroundColor: widget.buttonColor,
                    icon: Icons.info_outline,
                    iconColor: widget.iconColor,
                    iconTextGap: AppSpacing.s,
                    borderRadius: AppRadius.xs,
                    iconSize: AppIconSize.iconMd,
                  ),
                ),

                if (isAudioEdited == false) ...[
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 65,
                    child: PrimaryButton(
                      height: 33,
                      text: tr(context, 'edit'),
                      onPressed: () async {
                        final result = await AudioPreviewActionsUtils.editAudio(
                          context: context,
                          fileName: widget.fileName,
                          filePath: widget.filePath,
                          onStopPlayer: widget.onStopPlayer,
                        );

                        if (result != null) {
                          if (result.isEdited == true) {
                            setState(() {
                              isAudioEdited = result.isEdited;
                              editedFilePath = result.filePath;
                            });

                            widget.onEditStatusChanged?.call((
                              isEdited: true,
                              filePath: result.filePath,
                            ));
                          }
                        }
                      },
                      textStyle: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(
                            fontWeight: FontWeight.normal,
                            fontSize: 10.5,
                            letterSpacing: 0.5,
                          ),
                      backgroundColor: widget.buttonColor,
                      icon: Icons.cut_rounded,
                      iconColor: widget.iconColor,
                      iconTextGap: AppSpacing.s,
                      borderRadius: AppRadius.xs,
                      iconSize: AppIconSize.iconSm,
                    ),
                  ),
                ],

                const SizedBox(width: AppSpacing.sm),
                SizedBox(
                  width: 90,
                  child: PrimaryButton(
                    height: 33,
                    text: tr(context, 'open_With'),
                    onPressed: () async {
                      widget.onStopPlayer();
                      await AudioActionsUtils.openWith(
                        filePath: editedFilePath ?? widget.filePath,
                      );
                    },
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 10.5,
                      letterSpacing: 0.5,
                    ),
                    backgroundColor: widget.buttonColor,
                    icon: Icons.open_in_new_outlined,
                    iconColor: widget.iconColor,
                    iconTextGap: AppSpacing.s,
                    borderRadius: AppRadius.xs,
                    iconSize: AppIconSize.iconSm,
                  ),
                ),

                const SizedBox(width: AppSpacing.sm),
                shapeButton(
                  context,
                  Icons.share_outlined,
                  isSelected: false,
                  size: AppIconSize.iconLg,
                  onTap: () async {
                    widget.onStopPlayer();
                    await AudioActionsUtils.share(
                      filePath: editedFilePath ?? widget.filePath,
                    );
                  },
                  iconPadding: AppSpacing.s,
                  buttonColorValue: widget.buttonColor,
                  iconColorValue: widget.iconColor,
                ),

                const SizedBox(width: AppSpacing.sm),
                SizedBox(
                  width: 122,
                  child: PrimaryButton(
                    height: 33,
                    text: tr(context, 'menu_savetocollection'),
                    onPressed: () {
                      widget.onStopPlayer();
                      AudioActionsUtils.saveToCollection(
                        context: context,
                        filePath: editedFilePath ?? widget.filePath,
                        fileName: widget
                            .fileName, //if edited add (edited) to the file name too
                        ref: ref,
                      );
                    },
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.normal,
                      fontSize: 10,
                    ),
                    backgroundColor: widget.buttonColor,
                    icon: Icons.bookmark_border,
                    iconColor: widget.iconColor,
                    borderRadius: AppRadius.xs,
                    iconTextGap: AppSpacing.xxs,
                    iconSize: AppIconSize.iconMd,
                  ),
                ),

                if (isAudioEdited == false) ...[
                  const SizedBox(width: AppSpacing.sm),
                  shapeButton(
                    context,
                    Icons.delete,
                    isSelected: false,
                    size: AppIconSize.iconLg,
                    onTap: () {
                      widget.onStopPlayer();

                      if (!context.mounted) return;

                      AppWarningDialog.show(
                        context: context,
                        title: tr(context, "delete_audio"),
                        message: widget.isFromCollectionScreen
                            ? tr(context, "delete_audio_collection_message")
                            : tr(context, "delete_audio_message"),
                        acceptText: tr(context, "delete"),
                        declineText: tr(context, "close"),
                        onDiscardTextColor: Colors.blue,
                        onAcceptTextColor: AppColors.remove,
                        onAccept: () {
                          widget.onDeleteClicked();
                        },
                      );
                    },
                    iconPadding: AppSpacing.s,
                    buttonColorValue: widget.buttonColor,
                    iconColorValue: widget.iconColor,
                  ),
                ],
               
              ],
            ),
          ),
        );
      },
    );
  }
}
