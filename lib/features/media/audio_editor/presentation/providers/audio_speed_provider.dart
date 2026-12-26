import 'package:flowchat/features/media/audio_editor/presentation/view_model/speed/speed_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/speed/speed_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final speedViewModelProvider =
    NotifierProvider.autoDispose<SpeedViewModel, SpeedState>(
  SpeedViewModel.new,
);