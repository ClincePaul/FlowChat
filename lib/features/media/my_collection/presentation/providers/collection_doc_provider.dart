import 'package:flowchat/features/media/my_collection/presentation/view_model/collection_doc_view_model.dart';
import 'package:flutter_riverpod/legacy.dart';

final documentViewModelProvider =
    ChangeNotifierProvider.autoDispose<CollectionDocumentsViewModel>((ref) {
  return CollectionDocumentsViewModel();
});