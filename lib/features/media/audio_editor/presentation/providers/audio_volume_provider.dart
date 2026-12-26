import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final volumeViewModelProvider =
    NotifierProvider.autoDispose<VolumeViewModel, VolumeState>(
  VolumeViewModel.new,
);