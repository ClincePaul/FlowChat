import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadeout_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FadeOutEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const FadeOutEditor({super.key, required this.duration});

  @override
  ConsumerState<FadeOutEditor> createState() => _FadeOutEditorState();
}

class _FadeOutEditorState extends ConsumerState<FadeOutEditor> {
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
      ref.read(fadeOutViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant FadeOutEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fadeOutViewModelProvider);
    final viewModel = ref.read(fadeOutViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: AppColors.audioFadeOut,
      handleColor: AppColors.audioFadeOut,
      backgroundColor: AppColors.audioFadeOut.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
