import 'package:flutter/foundation.dart';
import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/storage/collection_item.dart';
import 'mixins/collection_selection_mixin.dart';

class CollectionDocumentsViewModel extends ChangeNotifier
    with CollectionSelectionMixin {
  CollectionDocumentsViewModel({
    AppStorageService? storageService,
  }) : storageService = storageService ?? AppStorageService();

  final AppStorageService storageService;

  List<CollectionItem> documents = [];

  bool isLoading = true;

  Future<void> loadDocuments({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      notifyListeners();
    }

    try {
      final items = await storageService.getCollectionItemsByType(
        AppStorageType.documents,
      );

      items.sort(
        (a, b) => b.savedAt.compareTo(a.savedAt),
      );

      documents = items;
    } catch (_) {
      documents = [];
    }

    if (!silent) {
      isLoading = false;
    }

    notifyListeners();
  }

  @override
  Future<void> deleteSelected() async {
    final itemsToDelete = documents
        .where((document) => selectedIds.contains(document.id))
        .toList();

    for (final document in itemsToDelete) {
      await storageService.deleteCollectionItem(document);
    }

    selectedIds.clear();
    isSelectionMode = false;

    await loadDocuments(silent: true);
  }

  Future<void> deleteSingleItem(CollectionItem item) async {
    await storageService.deleteCollectionItem(item);

    final updatedList = List<CollectionItem>.from(documents)
      ..removeWhere(
        (document) => document.id == item.id,
      );

    documents = updatedList;

    notifyListeners();
  }

  /// Raw DateTime keys.
  ///
  /// "Today"/"Yesterday" formatting is handled by the View.
  Map<DateTime, List<CollectionItem>> groupedByDay() {
    final Map<DateTime, List<CollectionItem>> groups = {};

    for (final document in documents) {
      final day = DateTime(
        document.savedAt.year,
        document.savedAt.month,
        document.savedAt.day,
      );

      groups.putIfAbsent(day, () => []).add(document);
    }

    return groups;
  }
}
