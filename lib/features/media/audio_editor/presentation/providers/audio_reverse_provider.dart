import 'package:flowchat/features/media/audio_editor/presentation/view_model/reverse/reverse_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/reverse/reverse_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final reverseViewModelProvider =
    NotifierProvider.autoDispose<ReverseViewModel, ReverseState>(
  ReverseViewModel.new,
);
