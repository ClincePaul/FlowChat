import 'dart:async';
import 'dart:io';
import 'package:flowchat/core/services/audio/audio_wave_merge_service.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

enum MicPermissionStatus { granted, denied, permanentlyDenied }

enum RecordingStatus { idle, recording, paused, finishing }

@immutable
class RecordingState {
  final RecordingStatus status;
  final Duration duration;
  final List<double> levels; // normalized 0..1, newest last

  /// Playable file while paused. Null otherwise.
  final String? previewPath;

  const RecordingState({
    this.status = RecordingStatus.idle,
    this.duration = Duration.zero,
    this.levels = const [],
    this.previewPath,
  });

  bool get isPaused => status == RecordingStatus.paused;
  bool get canControl =>
      status == RecordingStatus.recording || status == RecordingStatus.paused;

  RecordingState copyWith({
    RecordingStatus? status,
    Duration? duration,
    List<double>? levels,
    String? previewPath,
    bool clearPreview = false,
  }) => RecordingState(
    status: status ?? this.status,
    duration: duration ?? this.duration,
    levels: levels ?? this.levels,
    previewPath: clearPreview ? null : (previewPath ?? this.previewPath),
  );
}

class AudioRecordingService {
  static const int maxLevels = 150;

  /// Hard limit. At 22.05 kHz mono 16-bit WAV this is ~26 MB max.
  static const Duration maxDuration = Duration(minutes: 10);

  static const _config = RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: 22050,
    numChannels: 1,
  );

  final AudioRecorder _recorder = AudioRecorder();
  final Stopwatch _stopwatch = Stopwatch();
  final ValueNotifier<RecordingState> state = ValueNotifier(
    const RecordingState(),
  );

  Timer? _timer;
  StreamSubscription<Amplitude>? _ampSub;
  bool _disposed = false;
  bool _busy = false; // blocks overlapping start/pause/resume/finish

  final List<String> _segments = []; // finished segment files
  String? _currentSegment; // file being recorded right now
  String? _previewPath; // merged preview file (null if preview is a segment)
  final Set<String> _tempFiles = {}; // EVERYTHING we created, for cleanup

  // ── Permission (static, usable before the sheet exists) ──
  static MicPermissionStatus _map(PermissionStatus s) {
    if (s.isGranted) return MicPermissionStatus.granted;
    if (s.isPermanentlyDenied || s.isRestricted) {
      return MicPermissionStatus.permanentlyDenied;
    }
    return MicPermissionStatus.denied;
  }

  static Future<MicPermissionStatus> checkPermission() async =>
      _map(await Permission.microphone.status);

  static Future<MicPermissionStatus> requestPermission() async =>
      _map(await Permission.microphone.request());

  static Future<bool> openSettings() => openAppSettings();

  /// Call once in main(). Deletes leftovers from crashed/killed sessions.
  static Future<void> cleanupOrphans() async {
    try {
      final dir = await getTemporaryDirectory();
      final cutoff = DateTime.now().subtract(const Duration(hours: 1));
      await for (final e in dir.list()) {
        if (e is! File) continue;
        final name = e.uri.pathSegments.last;
        if (name.startsWith('audio_') &&
            (name.endsWith('.wav') || name.endsWith('.m4a')) &&
            (await e.lastModified()).isBefore(cutoff)) {
          try {
            await e.delete();
          } catch (_) {}
        }
      }
    } catch (_) {}
  }

  // ── Helpers ──
  void _update(RecordingState Function(RecordingState s) fn) {
    if (_disposed) return;
    state.value = fn(state.value);
  }

  void _stopTicking() {
    _timer?.cancel();
    _timer = null;
    _ampSub?.cancel();
    _ampSub = null;
    _stopwatch.stop();
  }

  Future<void> _waitNotBusy() async {
    for (var i = 0; _busy && i < 60; i++) {
      await Future.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<String> _newPath(String tag) async {
    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/audio_${tag}_${DateTime.now().microsecondsSinceEpoch}.wav';
    _tempFiles.add(path);
    return path;
  }

  Future<void> _deleteFile(String path) async {
    _tempFiles.remove(path);
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }

  Future<void> _deleteAllFiles() async {
    for (final p in _tempFiles.toList()) {
      await _deleteFile(p);
    }
    _segments.clear();
    _currentSegment = null;
    _previewPath = null;
  }

  /// Deletes the merged preview file (never a raw segment).
  Future<void> _dropPreview({String? keep}) async {
    final p = _previewPath;
    _previewPath = null;
    if (p != null && p != keep && !_segments.contains(p)) {
      await _deleteFile(p);
    }
  }

  /// Starts recording into a fresh segment file.
  Future<void> _startSegment() async {
    final path = await _newPath('seg');
    _currentSegment = path;
    await _recorder.start(_config, path: path);
  }

  /// Stops the recorder so the segment becomes a valid, playable file.
  Future<void> _closeSegment() async {
    String? stopped;
    try {
      stopped = await _recorder.stop();
    } catch (_) {}
    final path = stopped ?? _currentSegment;
    _currentSegment = null;
    if (path != null && await File(path).exists()) {
      if (!_segments.contains(path)) _segments.add(path);
    }
  }

  /// One playable file out of all segments.
  Future<String?> _buildCombined() async {
    if (_segments.isEmpty) return null;
    if (_segments.length == 1) return _segments.first;
    final out = await _newPath('merged');
    try {
       await WavMerger.merge(_segments, out);
    } catch (e) {
      await _deleteFile(out);
      rethrow;
    }
    return out;
  }

  // ── Recording lifecycle ──
  /// Returns false if recording could not start.
  Future<bool> start() async {
    if (_busy) return false;
    _busy = true;
    try {
      if (!await _recorder.hasPermission()) return false;

      await _startSegment();

      if (_disposed) {
        try {
          await _recorder.cancel();
        } catch (_) {}
        await _deleteAllFiles();
        return false;
      }

      _stopwatch
        ..reset()
        ..start();
      _beginTicking();

      _update(
        (s) => s.copyWith(
          status: RecordingStatus.recording,
          duration: Duration.zero,
          levels: const [],
          clearPreview: true,
        ),
      );
      return true;
    } catch (_) {
      try {
        await _recorder.cancel();
      } catch (_) {}
      await _deleteAllFiles();
      return false;
    } finally {
      _busy = false;
    }
  }

  void _beginTicking() {
    _timer?.cancel();
    _ampSub?.cancel();

    // Timer only reads the stopwatch, so it never drifts.
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      final elapsed = _stopwatch.elapsed;
      if (elapsed >= maxDuration) {
        pause(); // auto-pause at the limit (guarded by _busy)
        return;
      }
      if (elapsed.inSeconds != state.value.duration.inSeconds) {
        _update((s) => s.copyWith(duration: elapsed));
      }
    });

    _ampSub = _recorder
        .onAmplitudeChanged(const Duration(milliseconds: 100))
        .listen(_onAmplitude);
  }

  void _onAmplitude(Amplitude amp) {
    if (state.value.status != RecordingStatus.recording) return;
    // amp.current is dBFS (-160..0); speech sits around -40..-10.
    final level = ((amp.current + 45) / 45).clamp(0.0, 1.0);
    final levels = [...state.value.levels, level];
    if (levels.length > maxLevels) levels.removeAt(0);
    _update((s) => s.copyWith(levels: levels));
  }

  Future<void> pause() async {
    if (_busy || state.value.status != RecordingStatus.recording) return;
    _busy = true;
    _stopTicking();
    try {
      await _closeSegment(); // finalizes file => playable
      final preview = await _buildCombined();

      await _dropPreview(keep: preview); // remove older merged preview
      _previewPath = (preview != null && !_segments.contains(preview))
          ? preview
          : null;

      _update(
        (s) => s.copyWith(
          status: RecordingStatus.paused,
          duration: _stopwatch.elapsed,
          previewPath: preview,
        ),
      );
    } catch (_) {
      _update((s) => s.copyWith(status: RecordingStatus.paused));
    } finally {
      _busy = false;
    }
  }

  Future<void> resume() async {
    if (_busy || state.value.status != RecordingStatus.paused) return;
    if (_stopwatch.elapsed >= maxDuration) return; // limit reached
    _busy = true;
    try {
      await _startSegment();
      _stopwatch.start();
      _beginTicking();

      // Hide the player first, then delete the merged preview file.
      _update(
        (s) => s.copyWith(
          status: RecordingStatus.recording,
          clearPreview: true,
        ),
      );
      await _dropPreview();
    } catch (_) {
      // stay paused if the recorder couldn't restart
    } finally {
      _busy = false;
    }
  }

  Future<void> cancel() async {
    _stopTicking();
    await _waitNotBusy();
    try {
      await _recorder.cancel();
    } catch (_) {}
    await _deleteAllFiles();
    _update(
      (s) => s.copyWith(status: RecordingStatus.idle, clearPreview: true),
    );
  }

  Future<File?> finish() async {
    if (_busy || !state.value.canControl) return null;
    _busy = true;
    final wasRecording = state.value.status == RecordingStatus.recording;
    _update(
      (s) => s.copyWith(status: RecordingStatus.finishing, clearPreview: true),
    );
    _stopTicking();

    try {
      if (wasRecording) await _closeSegment();

      // Reuse the merged preview if we're paused and it already exists.
      final path = (!wasRecording && _previewPath != null)
          ? _previewPath
          : await _buildCombined();
      if (path == null) return null;

      final file = File(path);
      if (!await file.exists()) return null;

      _tempFiles.remove(path); // caller owns it now
      return file;
    } catch (_) {
      return null;
    } finally {
      await _deleteAllFiles(); // segments + previews, not the handed-off file
      _update((s) => s.copyWith(status: RecordingStatus.idle));
      _busy = false;
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    _stopTicking();
    await _waitNotBusy();
    try {
      await _recorder.cancel();
    } catch (_) {}
    try {
      await _recorder.dispose();
    } catch (_) {}
    await _deleteAllFiles(); // handed-off file is already out of the set
    state.dispose();
  }
}