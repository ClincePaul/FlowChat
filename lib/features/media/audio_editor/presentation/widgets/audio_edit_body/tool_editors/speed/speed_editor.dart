import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_speed_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpeedEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const SpeedEditor({super.key, required this.duration});

  @override
  ConsumerState<SpeedEditor> createState() => _SpeedEditorState();
}

class _SpeedEditorState extends ConsumerState<SpeedEditor> {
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

      ref.read(speedViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant SpeedEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(speedViewModelProvider);
    final viewModel = ref.read(speedViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioSpeed,
      handleColor: AppColors.audioSpeed,
      backgroundColor: AppColors.audioSpeed.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
