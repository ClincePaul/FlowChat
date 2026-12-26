import 'history_action.dart';

class HistoryState {
  final List<HistoryAction> actions;

  final int currentIndex;
  final HistoryActionType? activeSessionType;

  /// Unique ID for the current editing session.
  final int? activeSessionId;

  const HistoryState({
    this.actions = const [],
    this.currentIndex = 0,
    this.activeSessionType,
    this.activeSessionId,
  });

  bool get canUndo {
    return currentIndex > 0;
  }

  bool get canRedo {
    return currentIndex < actions.length;
  }

  bool get isEditing {
    return activeSessionType != null;
  }

  HistoryState copyWith({
    List<HistoryAction>? actions,
    int? currentIndex,
    HistoryActionType? activeSessionType,
    int? activeSessionId,
    bool clearSession = false,
  }) {
    return HistoryState(
      actions: actions ?? this.actions,
      currentIndex: currentIndex ?? this.currentIndex,
      activeSessionType: clearSession
          ? null
          : activeSessionType ?? this.activeSessionType,
      activeSessionId: clearSession
          ? null
          : activeSessionId ?? this.activeSessionId,
    );
  }
}
