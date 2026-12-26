import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_cut_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CutEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const CutEditor({
    super.key,
    required this.duration,
  });

  @override
  ConsumerState<CutEditor> createState() => _CutEditorState();
}

class _CutEditorState extends ConsumerState<CutEditor> {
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

      ref.read(cutViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant CutEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cutViewModelProvider);
    final viewModel = ref.read(cutViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioCut,
      handleColor: AppColors.audioCut,
      backgroundColor: AppColors.audioCut.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}