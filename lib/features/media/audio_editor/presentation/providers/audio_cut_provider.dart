
import 'package:flowchat/features/media/audio_editor/presentation/view_model/cut/cut_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/cut/cut_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cutViewModelProvider =
    NotifierProvider.autoDispose<CutViewModel, CutState>(
  CutViewModel.new,
);
