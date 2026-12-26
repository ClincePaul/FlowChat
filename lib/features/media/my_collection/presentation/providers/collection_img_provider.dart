import 'package:flowchat/features/media/my_collection/presentation/view_model/collection_images_view_model.dart';
import 'package:flutter_riverpod/legacy.dart';

final imagesViewModelProvider =
    ChangeNotifierProvider.autoDispose<CollectionImagesViewModel>((ref) {
  return CollectionImagesViewModel();
});