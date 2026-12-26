import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_trim_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TrimEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const TrimEditor({super.key, required this.duration});

  @override
  ConsumerState<TrimEditor> createState() => _TrimEditorState();
}

class _TrimEditorState extends ConsumerState<TrimEditor> {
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
      ref.read(trimViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant TrimEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(trimViewModelProvider);
    final viewModel = ref.read(trimViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioTrim,
      handleColor: AppColors.audioTrim,
      backgroundColor: AppColors.audioTrim.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}