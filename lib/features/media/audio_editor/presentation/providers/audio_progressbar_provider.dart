import 'package:flowchat/features/media/audio_editor/presentation/view_model/progressbar/audio_progressbar_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/progressbar/audio_progressbar_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioProgressBarViewModelProvider =
    NotifierProvider.autoDispose<AudioProgressBarViewModel, AudioProgressBarState>(
  AudioProgressBarViewModel.new,
);