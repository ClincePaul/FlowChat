import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

@immutable
class VoicePlayerState {
  final Duration duration;
  final Duration position;
  final bool isPlaying;
  final bool isSeeking;
  final double dragValueMs;
  final int speedIndex;

  const VoicePlayerState({
    this.duration = Duration.zero,
    this.position = Duration.zero,
    this.isPlaying = false,
    this.isSeeking = false,
    this.dragValueMs = 0,
    this.speedIndex = 0,
  });

  double get maxMs =>
      duration.inMilliseconds > 0 ? duration.inMilliseconds.toDouble() : 1.0;

  double get currentMs =>
      (isSeeking ? dragValueMs : position.inMilliseconds.toDouble())
          .clamp(0.0, maxMs);

  VoicePlayerState copyWith({
    Duration? duration,
    Duration? position,
    bool? isPlaying,
    bool? isSeeking,
    double? dragValueMs,
    int? speedIndex,
  }) =>
      VoicePlayerState(
        duration: duration ?? this.duration,
        position: position ?? this.position,
        isPlaying: isPlaying ?? this.isPlaying,
        isSeeking: isSeeking ?? this.isSeeking,
        dragValueMs: dragValueMs ?? this.dragValueMs,
        speedIndex: speedIndex ?? this.speedIndex,
      );
}

class VoicePlayerService {
  static const List<double> speeds = [1.0, 2.0, 3.0, 4.0];

  final AudioPlayer _player = AudioPlayer();
  final ValueNotifier<VoicePlayerState> state;

  final List<StreamSubscription> _subs = [];
  bool _disposed = false;

  VoicePlayerService({bool autoPlay = true})
      : state = ValueNotifier(VoicePlayerState(isPlaying: autoPlay));

  double get currentSpeed => speeds[state.value.speedIndex];

  void _update(VoicePlayerState Function(VoicePlayerState s) fn) {
    if (_disposed) return;
    state.value = fn(state.value);
  }

  Future<void> init(String filePath, {bool autoPlay = true}) async {
    try {
      final duration = await _player.setFilePath(filePath);
      _update((s) => s.copyWith(duration: duration ?? Duration.zero));

      _subs.add(_player.positionStream.listen((position) {
        if (state.value.isSeeking) return;

        // Ignore transient position events while loading/idle;
        // they caused the "jerk" right before playback settles.
        final ps = _player.processingState;
        if (ps == ProcessingState.idle || ps == ProcessingState.loading) return;

        _update((s) => s.copyWith(position: position));
      }));

      _subs.add(_player.durationStream.listen((d) {
        if (d == null) return;
        _update((s) => s.copyWith(duration: d));
      }));

      _subs.add(_player.playerStateStream.listen((ps) async {
        _update((s) => s.copyWith(isPlaying: ps.playing));

        if (ps.processingState == ProcessingState.completed) {
          await _player.pause();
          await _player.seek(Duration.zero);
          _update((s) => s.copyWith(isPlaying: false, position: Duration.zero));
        }
      }));

      if (autoPlay) unawaited(_player.play());
    } catch (_) {
      // Playback failed to initialize (bad/missing file).
      // Caller is expected to have verified the file exists.
    }
  }

  Future<void> togglePlayPause() async {
    if (state.value.isPlaying) {
      await _player.pause();
      return;
    }
    if (_player.processingState == ProcessingState.completed) {
      await _player.seek(Duration.zero);
    }
    unawaited(_player.play());
  }

  Future<void> stop() async {
    await _player.pause();
    _update((s) => s.copyWith(isPlaying: false));
  }

  Future<void> cycleSpeed() async {
    final next = (state.value.speedIndex + 1) % speeds.length;
    await _player.setSpeed(speeds[next]);
    _update((s) => s.copyWith(speedIndex: next));
  }

  // ── Seeking ──
  void seekStart(double ms) =>
      _update((s) => s.copyWith(isSeeking: true, dragValueMs: ms));

  void seekUpdate(double ms) => _update((s) => s.copyWith(dragValueMs: ms));

  Future<void> seekEnd(double ms) async {
    final target = Duration(milliseconds: ms.toInt());
    await _player.seek(target);
    _update((s) => s.copyWith(isSeeking: false, position: target));
  }

  static String format(Duration d) =>
      '${d.inMinutes}:${d.inSeconds.remainder(60).toString().padLeft(2, '0')}';

  void dispose() {
    _disposed = true;
    for (final s in _subs) {
      s.cancel();
    }
    _player.pause();
    _player.dispose();
    state.dispose();
  }
}