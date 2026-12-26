
import 'package:flowchat/features/media/audio_editor/presentation/view_model/fadein/fadein_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/fadein/fadein_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final fadeInViewModelProvider =
    NotifierProvider.autoDispose<FadeInViewModel, FadeInState>(
  FadeInViewModel.new,
);
