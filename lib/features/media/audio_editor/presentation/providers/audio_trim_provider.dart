import 'package:flowchat/features/media/audio_editor/presentation/view_model/trim/trim_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/trim/trim_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final trimViewModelProvider =
    NotifierProvider.autoDispose<TrimViewModel, TrimState>(
  TrimViewModel.new,
);