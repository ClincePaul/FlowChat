import 'package:flutter/foundation.dart';

mixin CollectionSelectionMixin on ChangeNotifier {
  bool isSelectionMode = false;
  final Set<String> selectedIds = {};

  bool get hasSelection => selectedIds.isNotEmpty;

  void enterSelectionMode() {
    isSelectionMode = true;
    notifyListeners();
  }

  void unselectAll() {
    isSelectionMode = false;
    selectedIds.clear();
    notifyListeners();
  }

  void toggleItemSelection(String id) {
    if (!selectedIds.remove(id)) {
      selectedIds.add(id);
    }
    notifyListeners();
  }

  /// True only when every id in [ids] is currently selected.
  /// Used to drive the tri-state header checkbox per date group.
  bool isGroupFullySelected(List<String> ids) {
    if (ids.isEmpty) return false;
    return ids.every(selectedIds.contains);
  }

  /// Tapping the header checkbox: if the whole group is already
  /// selected, clear just that group; otherwise select the whole group.
  void toggleGroupSelection(List<String> ids) {
    final allSelected = ids.every(selectedIds.contains);

    if (allSelected) {
      selectedIds.removeAll(ids);
    } else {
      isSelectionMode = true;
      selectedIds.addAll(ids);
    }

    notifyListeners();
  }

  /// Each concrete viewmodel implements this using its own storage type.
  Future<void> deleteSelected();
}