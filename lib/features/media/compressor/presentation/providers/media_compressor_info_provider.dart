import 'package:flowchat/features/media/compressor/presentation/viewmodel/media_compressor_state.dart';
import 'package:flowchat/features/media/compressor/presentation/viewmodel/media_compressor_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mediaCompressorInfoViewmodelProvider =
    NotifierProvider.autoDispose<MediaCompressorViewmodel, MediaCompressorState>(
  MediaCompressorViewmodel.new,
);