
enum HistoryActionType {
  filter,
  draw,
  curve,
  crop,
  rotate,
  flip,
  text,
  sticker,
}

class HistoryAction {
  final HistoryActionType type;

  /// Identifies the editing session that created this action.
  final int sessionId;

  const HistoryAction({
    required this.type,
    required this.sessionId,
  });
}