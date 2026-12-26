import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadein_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FadeInEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const FadeInEditor({super.key, required this.duration});

  @override
  ConsumerState<FadeInEditor> createState() => _FadeInEditorState();
}

class _FadeInEditorState extends ConsumerState<FadeInEditor> {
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
      ref.read(fadeInViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant FadeInEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fadeInViewModelProvider);
    final viewModel = ref.read(fadeInViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioFadeIN,
      handleColor: AppColors.audioFadeIN,
      backgroundColor: AppColors.audioFadeIN.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
