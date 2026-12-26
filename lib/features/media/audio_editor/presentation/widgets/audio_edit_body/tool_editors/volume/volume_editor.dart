import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_volume_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VolumeEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const VolumeEditor({super.key, required this.duration});

  @override
  ConsumerState<VolumeEditor> createState() => _VolumeEditorState();
}

class _VolumeEditorState extends ConsumerState<VolumeEditor> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  void _initialize() {
    Future.microtask(() {
      if (!mounted) {
        return;
      }
      ref.read(volumeViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant VolumeEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(volumeViewModelProvider);
    final viewModel = ref.read(volumeViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioVolume,
      handleColor: AppColors.audioVolume,
      backgroundColor: AppColors.audioVolume.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
