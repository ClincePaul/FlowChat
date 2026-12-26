import 'package:flowchat/features/media/my_collection/presentation/view_model/collection_audio_view_model.dart';
import 'package:flutter_riverpod/legacy.dart';

final audioViewModelProvider =
    ChangeNotifierProvider.autoDispose<CollectionAudioViewModel>((ref) {
  return CollectionAudioViewModel();
});