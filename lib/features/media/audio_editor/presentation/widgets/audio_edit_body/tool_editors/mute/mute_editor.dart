import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_mute_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_range_selection_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MuteEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const MuteEditor({super.key, required this.duration});

  @override
  ConsumerState<MuteEditor> createState() => _MuteEditorState();
}

class _MuteEditorState extends ConsumerState<MuteEditor> {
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

      ref.read(muteViewModelProvider.notifier).initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant MuteEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(muteViewModelProvider);

    final viewModel = ref.read(muteViewModelProvider.notifier);

    return AudioRangeSelectionOverlay(
      start: state.start,
      end: state.end,
      duration: state.duration,
      borderColor: Colors.red,
      handleColor: Colors.red,
      backgroundColor: Colors.red.withValues(alpha: 0.15),
      onStartChanged: viewModel.setStart,
      onEndChanged: viewModel.setEnd,
    );
  }
}
