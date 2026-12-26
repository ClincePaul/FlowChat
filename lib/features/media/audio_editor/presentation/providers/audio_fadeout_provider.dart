
import 'package:flowchat/features/media/audio_editor/presentation/view_model/fadeout/fadeout_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/fadeout/fadeout_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final fadeOutViewModelProvider =
    NotifierProvider.autoDispose<FadeOutViewModel, FadeOutState>(
  FadeOutViewModel.new,
);
