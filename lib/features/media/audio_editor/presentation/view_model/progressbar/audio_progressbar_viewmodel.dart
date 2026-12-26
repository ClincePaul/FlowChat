import 'package:flowchat/features/media/audio_editor/presentation/view_model/progressbar/audio_progressbar_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioProgressBarViewModel extends Notifier<AudioProgressBarState> {
  @override
  AudioProgressBarState build() {
    return const AudioProgressBarState();
  }

  bool canSeek(Duration duration) {
    return duration > Duration.zero;
  }

  Duration positionFromDx({
    required double dx,
    required double trackWidth,
    required Duration duration,
  }) {
    if (duration <= Duration.zero || trackWidth <= 0) {
      return Duration.zero;
    }

    final clampedDx = dx.clamp(0.0, trackWidth);

    final fraction = clampedDx / trackWidth;

    final milliseconds = (duration.inMilliseconds * fraction).round();

    return Duration(milliseconds: milliseconds);
  }

Duration? handleTap({
  required double dx,
  required double trackWidth,
  required Duration duration,
}) {
  if (!canSeek(duration)) {
    return null;
  }

  final newPosition = positionFromDx(
    dx: dx,
    trackWidth: trackWidth,
    duration: duration,
  );

  state = state.copyWith(
    dragPosition: newPosition,
  );

  return newPosition;
}
  void startDrag({
    required double dx,
    required double trackWidth,
    required Duration duration,
  }) {
    if (!canSeek(duration)) {
      return;
    }

    final newPosition = positionFromDx(
      dx: dx,
      trackWidth: trackWidth,
      duration: duration,
    );

    state = state.copyWith(isDragging: true, dragPosition: newPosition);
  }

  void updateDrag({
    required double dx,
    required double trackWidth,
    required Duration duration,
  }) {
    if (!state.isDragging || !canSeek(duration)) {
      return;
    }

    final newPosition = positionFromDx(
      dx: dx,
      trackWidth: trackWidth,
      duration: duration,
    );

    state = state.copyWith(dragPosition: newPosition);
  }

  Duration? endDrag() {
    if (!state.isDragging || state.dragPosition == null) {
      return null;
    }

    final finalPosition = state.dragPosition;

    state = const AudioProgressBarState();

    return finalPosition;
  }

  void clearDragPosition() {
    if (!state.isDragging && state.dragPosition == null) {
      return;
    }

    state = const AudioProgressBarState();
  }

  void clearTemporaryPosition() {
    if (state.isDragging) {
      return;
    }

    if (state.dragPosition == null) {
      return;
    }

    state = state.copyWith(clearDragPosition: true);
  }

  void syncWithPlayerPosition({required Duration playerPosition}) {
    final dragPosition = state.dragPosition;

    if (dragPosition == null || state.isDragging) {
      return;
    }

    final difference =
        (playerPosition.inMilliseconds - dragPosition.inMilliseconds).abs();

    if (difference <= 100) {
      state = state.copyWith(clearDragPosition: true);
    }
  }
}
