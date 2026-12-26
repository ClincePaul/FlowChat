import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'history_action.dart';
import 'history_state.dart';

class HistoryViewModel extends Notifier<HistoryState> {
  int _sessionCounter = 0;

  @override
  HistoryState build() => const HistoryState();

  /// Explicitly opens a session for [type]. Usually you don't need to call
  /// this directly — push() auto-starts a session on the first edit.
  void startSession(HistoryActionType type) {
    if (state.isEditing) return; // already in a session
    _sessionCounter++;
    state = state.copyWith(
      activeSessionType: type,
      activeSessionId: _sessionCounter,
    );
  }

  /// Call this every time the user performs an edit inside a tool
  /// (curve drag, filter change, crop adjustment, etc).
  void push(HistoryActionType type) {
    if (!state.isEditing) {
      startSession(type);
    }

    final actions = List<HistoryAction>.from(state.actions);

    // Remove any redo-able future actions once a new edit is made.
    if (state.currentIndex < actions.length) {
      actions.removeRange(state.currentIndex, actions.length);
    }

    actions.add(HistoryAction(type: type, sessionId: state.activeSessionId!));

    state = state.copyWith(actions: actions, currentIndex: actions.length);
  }

  HistoryAction? undoAction() {
    if (!state.canUndo) return null;
    final action = state.actions[state.currentIndex - 1];
    state = state.copyWith(currentIndex: state.currentIndex - 1);
    return action;
  }

  HistoryAction? redoAction() {
    if (!state.canRedo) return null;
    final action = state.actions[state.currentIndex];
    state = state.copyWith(currentIndex: state.currentIndex + 1);
    return action;
  }

  /// User pressed SAVE. Keep every action from this session in the
  /// undo/redo stack — just close the session so isEditing becomes false.
  void finishSession() {
    state = state.copyWith(clearSession: true);
  }

  /// User pressed DISCARD. Strip out every action that belongs to the
  /// active session (so undo/redo no longer knows about them), then
  /// close the session.
  void discardSession() {
    final sessionId = state.activeSessionId;

    if (sessionId == null) {
      state = state.copyWith(clearSession: true);
      return;
    }

    // How many of the removed actions were "before" the current undo
    // pointer, so we can shift currentIndex correctly.
    final removedBeforeIndex = state.actions
        .take(state.currentIndex)
        .where((a) => a.sessionId == sessionId)
        .length;

    final remaining = state.actions
        .where((a) => a.sessionId != sessionId)
        .toList();

    state = state.copyWith(
      actions: remaining,
      currentIndex: state.currentIndex - removedBeforeIndex,
      clearSession: true,
    );
  }

  void clear() {
    state = const HistoryState();
    _sessionCounter = 0;
  }
}
