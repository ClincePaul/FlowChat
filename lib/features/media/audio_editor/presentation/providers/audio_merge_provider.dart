import 'package:flowchat/features/media/audio_editor/presentation/view_model/merge/merge_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/merge/merge_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mergeViewModelProvider =
    NotifierProvider.autoDispose<MergeViewModel, MergeState>(
  MergeViewModel.new,
);
