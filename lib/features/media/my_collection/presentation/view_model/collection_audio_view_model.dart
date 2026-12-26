import 'package:flutter/foundation.dart';

import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/storage/collection_item.dart';

import 'mixins/collection_selection_mixin.dart';

class CollectionAudioViewModel extends ChangeNotifier
    with CollectionSelectionMixin {
  CollectionAudioViewModel({AppStorageService? storageService})
    : storageService = storageService ?? AppStorageService();

  final AppStorageService storageService;

  List<CollectionItem> audios = [];

  bool isLoading = true;

  Future<void> loadAudio({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      notifyListeners();
    }

    try {
      final items = await storageService.getCollectionItemsByType(
        AppStorageType.audio,
      );

      items.sort((a, b) => b.savedAt.compareTo(a.savedAt));

      audios = items;
    } catch (_) {
      audios = [];
    }

    if (!silent) {
      isLoading = false;
    }

    notifyListeners();
  }

  @override
  Future<void> deleteSelected() async {
    final itemsToDelete = audios
        .where((audio) => selectedIds.contains(audio.id))
        .toList();

    for (final audio in itemsToDelete) {
      await storageService.deleteCollectionItem(audio);
    }

    selectedIds.clear();
    isSelectionMode = false;

    await loadAudio(silent: true);
  }

  Future<void> deleteSingleItem(CollectionItem item) async {
    await storageService.deleteCollectionItem(item);

    final updatedList = List<CollectionItem>.from(audios)
      ..removeWhere((audio) => audio.id == item.id);

    audios = updatedList;

    notifyListeners();
  }

  /// Raw DateTime keys.
  ///
  /// "Today"/"Yesterday" formatting is handled by the View.
  Map<DateTime, List<CollectionItem>> groupedByDay() {
    final Map<DateTime, List<CollectionItem>> groups = {};

    for (final audio in audios) {
      final day = DateTime(
        audio.savedAt.year,
        audio.savedAt.month,
        audio.savedAt.day,
      );

      groups.putIfAbsent(day, () => []).add(audio);
    }

    return groups;
  }
}
