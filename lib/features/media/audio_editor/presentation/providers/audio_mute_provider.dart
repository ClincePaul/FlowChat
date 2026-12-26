import 'package:flowchat/features/media/audio_editor/presentation/view_model/mute/mute_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/mute/mute_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final muteViewModelProvider =
    NotifierProvider.autoDispose<MuteViewModel, MuteState>(
  MuteViewModel.new,
);
