import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_reverse_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReverseEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const ReverseEditor({super.key, required this.duration});

  @override
  ConsumerState<ReverseEditor> createState() => _ReverseEditorState();
}

class _ReverseEditorState extends ConsumerState<ReverseEditor> {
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

      ref.read(reverseViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant ReverseEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reverseViewModelProvider);
    final viewModel = ref.read(reverseViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioReverse,
      handleColor: AppColors.audioReverse,
      backgroundColor: AppColors.audioReverse.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
