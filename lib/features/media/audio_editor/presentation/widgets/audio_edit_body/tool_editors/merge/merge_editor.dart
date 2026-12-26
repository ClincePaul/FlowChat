import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_merge_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MergeEditor extends ConsumerStatefulWidget {
  final Duration duration;

  const MergeEditor({
    super.key,
    required this.duration,
  });

  @override
  ConsumerState<MergeEditor> createState() => _MergeEditorState();
}

class _MergeEditorState extends ConsumerState<MergeEditor> {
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

      ref
          .read(mergeViewModelProvider.notifier)
          .initialize(widget.duration);
    });
  }

  @override
  void didUpdateWidget(covariant MergeEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Merge does not require a time-range overlay.
    return const SizedBox.shrink();
  }
}