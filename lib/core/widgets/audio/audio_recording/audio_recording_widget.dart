import 'dart:io';
import 'package:flowchat/core/services/audio/audio_recorder_service.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/state/theme/ui_theme_provider.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/audio/audio_recording/audio_recording_actions.dart';
import 'package:flowchat/core/widgets/audio/audio_recording/recording_sheet_body.dart';
import 'package:flowchat/core/widgets/audio/audio_recording/recording_sheet_header.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioRecordingBottomSheet extends ConsumerStatefulWidget {
  final ValueChanged<File> onSend;

  const AudioRecordingBottomSheet({super.key, required this.onSend});

  @override
  ConsumerState<AudioRecordingBottomSheet> createState() =>
      _AudioRecordingBottomSheetState();
}

class _AudioRecordingBottomSheetState
    extends ConsumerState<AudioRecordingBottomSheet> {
  final _service = AudioRecordingService();

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final ok = await _service.start();

    if (!mounted) return;
    if (ok) return;
    AppSoundService.play(AppSound.notification);
    AppStatusBanner.show(
      context: context,
      message: tr(context, 'couldnotstartrecording'),
      icon: Icons.mic_outlined,
      position: AppStatusBannerPosition.top,
    );

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    final navigator = Navigator.of(context);
    await _service.cancel();
    if (mounted) {
      navigator.pop();
    }
  }

  Future<void> _send() async {
    if (!_service.state.value.canControl) return;
    final file = await _service.finish();
    if (!mounted) return;
    if (file == null) {
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'couldnotsendrecording'),
        icon: Icons.mic_outlined,
        position: AppStatusBannerPosition.top,
      );
    } else {
      widget.onSend(file);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = ref.watch(uiThemeProvider);

    return ValueListenableBuilder<RecordingState>(
      valueListenable: _service.state,
      builder: (context, s, _) {
        final enabled = s.canControl;
        final iconColor = enabled
            ? themeColor
            : Theme.of(context).disabledColor;

        return AppBottomSheet(
          borderRadius: AppRadius.xl,
          child: Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              left: AppSpacing.xxs,
              right: AppSpacing.xs,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BottomSheetDragHandle(),
                  AudioRecordingStatus(
                    duration: s.duration,
                    isPaused: s.isPaused,
                    themeColor: themeColor,
                    onDeleteClicked: () {
                      HapticUtils.tap();
                      AppSoundService.play(AppSound.delete);
                      _delete();
                    },
                    oResumePauseClicked: (s.isPaused
                        ? () {
                            HapticUtils.tap();
                            _service.resume();
                          }
                        : () {
                            HapticUtils.tap();
                            _service.pause();
                          }),
                  ),
                  const SizedBox(height: AppSpacing.lgPlus),
                  RecordingSheetBody(
                    iconColor: iconColor,
                    recordings: s,
                    onSendClicked: enabled ? () => _send() : null,
                    themeColor: themeColor,
                  ),
                  const SizedBox(height: AppSpacing.mdPlus),
                  const AudioRecordingActions(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
