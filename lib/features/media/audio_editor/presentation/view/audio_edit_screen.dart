import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_coordinator.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/placeholder/tools_screen_placeholder.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_header/audio_edit_appbar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_action/audio_editor_tool_grid.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_progress_bar/audio_progress_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/position_indicator.dart';
import 'package:flowchat/features/media/audio_editor/utils/save_helper_dialogue.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioEditorScreen extends ConsumerStatefulWidget {
  final String filePath;
  final String fileName;

  const AudioEditorScreen({
    super.key,
    required this.filePath,
    required this.fileName,
  });

  @override
  ConsumerState<AudioEditorScreen> createState() => _AudioEditorScreenState();
}

class _AudioEditorScreenState extends ConsumerState<AudioEditorScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (!mounted) {
        return;
      }
      ref
          .read(audioEditorViewModelProvider.notifier)
          .initialize(filePath: widget.filePath, fileName: widget.fileName);
    });
  }

  Future<void> _handleBack() async {
    final audioEditorState = ref.read(audioEditorViewModelProvider);
    if (!audioEditorState.hasUnsavedChanges) {
      await _resetAndPop();
      return;
    }
    AudioEditWarningDialogUtils.showhandleBackDialog(
      context: context,
      onAccept: () async {
        BuildContext? loaderContext;
        showDialog(
          context: context,
          barrierDismissible: false,
          barrierColor: AppColors.loadingBarrierColor.withValues(alpha: 0.07),
          builder: (dialogContext) {
            loaderContext = dialogContext;
            return const AppLoadingDialog();
          },
        );
        var shouldReturnEditor = false;
        try {
          final audioEditorViewModel = ref.read(
            audioEditorViewModelProvider.notifier,
          );
          final saved = await audioEditorViewModel.saveAudio();
          if (!saved || !mounted) return;
          AudioEditorCoordinator.resetCurrentToolState(ref);
          shouldReturnEditor = true;
          // await _resetAndPop();
        } finally {
          if (loaderContext != null && loaderContext!.mounted) {
            Navigator.of(loaderContext!).pop();
          }
          if (shouldReturnEditor && mounted) {
            await _resetAndPop();
          }
        }
      },
      onDiscard: () async {
        if (!mounted) {
          return;
        }
        await AudioEditorCoordinator.resetCurrentTool(ref);
        final audioEditorViewModel = ref.read(
          audioEditorViewModelProvider.notifier,
        );
        audioEditorViewModel.clearActiveToolRange();
        audioEditorViewModel.setHasUnsavedChanges(false);
        await _resetAndPop();
      },
    );
  }

  Future<void> _resetAndPop() async {
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );

    final editedFilePath = audioEditorViewModel.filePath;
    final isEdited = audioEditorViewModel.isEdited;

    await Future.delayed(const Duration(milliseconds: 200));

    if (!mounted) return;

    Navigator.of(context).pop((filePath: editedFilePath, isEdited: isEdited));

    audioEditorViewModel.reset();
  }

  Future<void> _handleToolSelected(AudioEditToolEntity tool) async {
    final audioEditorState = ref.read(audioEditorViewModelProvider);
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    if (!audioEditorState.hasUnsavedChanges) {
      await audioEditorViewModel.selectTool(tool);
      return;
    }
    AudioEditWarningDialogUtils.showUnsavedChangesDialog(
      context: context,
      ref: ref,
      targetTool: tool,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(audioEditorViewModelProvider);
    final viewModel = ref.read(audioEditorViewModelProvider.notifier);
    final bgColor = AppThemeColors.collectionScreenBgColor(context);
    final cardColor = AppThemeColors.cardColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        await _handleBack();
      },
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AudioEditAppBar(
          backgroundColor: bgColor,
          onBack: _handleBack,
          fileName: widget.fileName,
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            top: 0,
            left: AppSpacing.smPlus,
            right: AppSpacing.smPlus,
            bottom: AppSpacing.smPlus,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.md),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          shapeButton(
                            context,
                            Icons.audiotrack_rounded,
                            isSelected: false,
                            iconPadding: AppSpacing.xxs,
                            buttonColorValue: cardColor,
                            iconColorValue: AppColors.audio,
                          ),

                          const SizedBox(width: AppSpacing.s),

                          Expanded(
                            child: Text(
                              widget.fileName,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(fontWeight: FontWeight.normal),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: AppSpacing.mdPlus),

                      AudioPlayerProgressBar(
                        position: state.position,
                        duration: state.duration,
                        isPlaying: state.isPlaying,
                        cardColor: cardColor,
                        iconColor: iconColor,
                        screenBgColor: bgColor,
                        selectedToolId: state.selectedToolId,
                        onPlayPause: viewModel.togglePlayback,
                        onSeekBackward: viewModel.seekBackward5Seconds,
                        onSeekForward: viewModel.seekForward5Seconds,
                        onSeek: viewModel.seekToPosition,
                      ),

                      const SizedBox(height: AppSpacing.s),

                      PositionIndicator(
                        position: state.position,
                        duration: state.duration,
                        cardColor: cardColor,
                        iconColor: iconColor,
                        screenBgColor: bgColor,
                        selectedToolName: state.selectedTool?.labelKey,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.s),
              AudioToolOptionPlaceholder(
                selectedToolId: state.selectedToolId,
                duration: state.duration,
                cardColor: cardColor,
                iconColor: iconColor,
              ),
              const SizedBox(height: AppSpacing.sm),
              AudioEditorToolGrid(
                tools: state.tools,
                cardColor: cardColor,
                iconColor: iconColor,
                selectedToolId: state.selectedToolId,
                onToolSelected: _handleToolSelected,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
