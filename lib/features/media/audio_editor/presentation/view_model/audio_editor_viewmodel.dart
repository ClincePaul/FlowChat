import 'dart:async';
import 'dart:io';
import 'package:flowchat/features/media/audio_editor/data/service/audio_processing_service.dart';
import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

class AudioEditorViewModel extends Notifier<AudioEditorState> {
  late final AudioPlayer _audioPlayer;

  StreamSubscription<Duration?>? _durationSubscription;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  String _originalFilePath = '';
  String _filePath = '';
  String _fileName = '';
  String _originalBackupPath = '';
  bool _isEdited = false;
  bool _isHandlingCompletion = false;
  final tempFileService = const AudioTempFileService();

  @override
  AudioEditorState build() {
    _audioPlayer = AudioPlayer();
    ref.onDispose(() {
      _durationSubscription?.cancel();
      _positionSubscription?.cancel();
      _playerStateSubscription?.cancel();
      _audioPlayer.dispose();
    });
    return const AudioEditorState();
  }

  String get filePath => _filePath;
  String get originalFilePath => _originalFilePath;
  String get fileName => _fileName;
  bool get isEdited => _isEdited;

  Future<void> initialize({
    required String filePath,
    required String fileName,
  }) async {
    if (state.isClosing) {
      return;
    }
    await _createOriginalBackup(filePath);
    _originalFilePath = filePath;
    _filePath = filePath;
    _fileName = fileName;
    _isEdited = false;
    _loadTools();
    await _initializeAudio();
  }

  String _getAudioExtension(String path) {
    final fileName = path.split(Platform.pathSeparator).last;
    final dotIndex = fileName.lastIndexOf('.');

    if (dotIndex <= 0) return '.audio';

    return fileName.substring(dotIndex);
  }

  Future<void> _createOriginalBackup(String sourcePath) async {
    final sourceFile = File(sourcePath);
    if (!await sourceFile.exists()) {
      throw Exception('Original audio file does not exist.');
    }
    await _cleanupOldOriginalBackups();
    final extension = _getAudioExtension(sourcePath);
    final backupPath =
        '${Directory.systemTemp.path}/flowchat_original_'
        '${DateTime.now().microsecondsSinceEpoch}$extension';

    final backupFile = await sourceFile.copy(backupPath);
    _originalBackupPath = backupFile.path;
  }

  void _loadTools() {
    final getAudioEditToolsUseCase = ref.read(getAudioEditToolsUseCaseProvider);
    final tools = getAudioEditToolsUseCase();
    if (state.isClosing) {
      return;
    }
    state = state.copyWith(tools: tools);
  }

  Future<void> selectTool(AudioEditToolEntity tool) async {
    if (state.isClosing) {
      return;
    }
    final isSameTool = state.selectedToolId == tool.id;
    if (isSameTool) {
      state = state.copyWith(clearSelectedTool: true);
      return;
    }
    state = state.copyWith(selectedToolId: tool.id);
    await pausePlayer();
  }

  void clearSelectedTool() {
    if (state.isClosing) {
      return;
    }
    state = state.copyWith(clearSelectedTool: true);
  }

  Future<void> updateCurrentAudio({required String processedFilePath}) async {
    if (state.isClosing) {
      return;
    }
    if (processedFilePath.isEmpty) {
      return;
    }
    if (_filePath == processedFilePath) {
      return;
    }
    final outgoingPath = _filePath; // capture BEFORE overwrite
    try {
      final processedFile = await _audioFileExists(processedFilePath);
      if (!processedFile) {
        throw Exception('Processed audio file does not exist.');
      }
      await pausePlayer();
      _filePath = processedFilePath;
      await _preparePlayer();
      if (state.isClosing) {
        return;
      }
      state = state.copyWith(hasUnsavedChanges: true);

      // Enforce: never more than one non-original file alive at once
      if (outgoingPath.isNotEmpty &&
          outgoingPath != _originalFilePath &&
          outgoingPath != processedFilePath) {
        await tempFileService.deleteIfExists(outgoingPath);
      }
    } catch (e) {
      //
    }
  }

  Future<void> _initializeAudio() async {
    await _preparePlayer();
  }

  Future<void> _preparePlayer() async {
    if (_filePath.isEmpty) {
      return;
    }
    try {
      state = state.copyWith(isPreparing: true);
      await _cancelPlayerListeners();
      await _audioPlayer.setFilePath(_filePath);
      if (state.isClosing) {
        return;
      }
      state = state.copyWith(
        duration: _audioPlayer.duration ?? Duration.zero,
        position: Duration.zero,
        isPlaying: false,
        isPreparing: false,
      );
      _listenToPlayer();
    } catch (e) {
      if (state.isClosing) {
        return;
      }
      state = state.copyWith(isPreparing: false);
    }
  }

  void _listenToPlayer() {
    _durationSubscription = _audioPlayer.durationStream.listen((duration) {
      if (state.isClosing) {
        return;
      }
      state = state.copyWith(duration: duration ?? Duration.zero);
    });
    _positionSubscription = _audioPlayer.positionStream.listen((position) {
      if (state.isClosing) {
        return;
      }
      state = state.copyWith(position: position);
    });
    _playerStateSubscription = _audioPlayer.playerStateStream.listen((
      playerState,
    ) {
      if (state.isClosing) {
        return;
      }

      if (playerState.processingState == ProcessingState.completed) {
      state = state.copyWith(isPlaying: false);
      unawaited(_onPlaybackCompleted());
      return;
    }

      state = state.copyWith(isPlaying: playerState.playing);
    });
  }

  Future<void> _cancelPlayerListeners() async {
    await _durationSubscription?.cancel();
    await _positionSubscription?.cancel();
    await _playerStateSubscription?.cancel();

    _durationSubscription = null;
    _positionSubscription = null;
    _playerStateSubscription = null;
  }

  Future<void> togglePlayback() async {
    if (state.isPreparing || state.isClosing) {
      return;
    }
    try {
      if (state.isPlaying) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.play();
      }
    } catch (e) {
      //
    }
  }

  Future<void> pausePlayer() async {
    if (state.isClosing) {
      return;
    }
    try {
      await _audioPlayer.pause();
    } catch (e) {
      //
    }
  }

  Future<void> seekBackward5Seconds() async {
    if (state.isPreparing || state.isClosing) {
      return;
    }
    final newPosition = state.position - const Duration(seconds: 5);
    await _audioPlayer.seek(
      newPosition < Duration.zero ? Duration.zero : newPosition,
    );
  }

  Future<void> seekForward5Seconds() async {
    if (state.isPreparing || state.isClosing) {
      return;
    }
    final newPosition = state.position + const Duration(seconds: 5);
    await _audioPlayer.seek(
      newPosition > state.duration ? state.duration : newPosition,
    );
  }

  Future<void> seekToPosition(Duration position) async {
    if (state.isPreparing || state.isClosing) {
      return;
    }
    final clamped = position < Duration.zero
        ? Duration.zero
        : position > state.duration
        ? state.duration
        : position;
    await _audioPlayer.seek(clamped);
  }

  Future<bool> saveAudio() async {
    if (state.isClosing) return false;
    if (!state.hasUnsavedChanges) return true;
    if (_originalFilePath.isEmpty || _filePath.isEmpty) return false;

    final editedTempPath = _filePath; // capture before we reset _filePath
    try {
      state = state.copyWith(isPreparing: true);
      await pausePlayer();
      const audioProcessingService = AudioProcessingService();
      await audioProcessingService.replaceOriginalFile(
        originalPath: _originalFilePath,
        editedPath: _filePath,
      );
      if (!ref.mounted || state.isClosing) return false;
      _filePath = _originalFilePath;
      await _preparePlayer();
      if (!ref.mounted || state.isClosing) return false;
      state = state.copyWith(
        hasUnsavedChanges: false,
        isPreparing: false,
        clearActiveToolRange: true,
      );

      if (editedTempPath != _originalFilePath) {
        await tempFileService.deleteIfExists(editedTempPath);
      }
      _isEdited = true;
      return true;
    } catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(isPreparing: false);
      return false;
    }
  }

  Future<bool> handleBack() async {
    if (state.isClosing) {
      return true;
    }
    state = state.copyWith(isClosing: true);
    try {
      await _audioPlayer.stop();
    } catch (e) {
      //
    }

    return true;
  }

  void reset() {
    final backupPath = _originalBackupPath;
    _originalFilePath = '';
    _originalBackupPath = '';
    _filePath = '';
    _fileName = '';
    _isEdited = false;
    state = const AudioEditorState();
     unawaited(_audioPlayer.setLoopMode(LoopMode.off).catchError((_) {}));
   if (backupPath.isNotEmpty) {
    unawaited(tempFileService.deleteIfExists(backupPath));
  }
  }

Future<void> _onPlaybackCompleted() async {
  if (_isHandlingCompletion) return;
  _isHandlingCompletion = true;
  try {
    // Order matters: pause first so `playing` becomes false,
    // then rewind so the next play starts from the beginning.
    await _audioPlayer.pause();
    await _audioPlayer.seek(Duration.zero);
    if (!ref.mounted || state.isClosing) return;
    state = state.copyWith(isPlaying: false, position: Duration.zero);
  } catch (_) {
    //
  } finally {
    _isHandlingCompletion = false;
  }
}

Future<void> toggleLoop() async {
  if (state.isClosing) return;
  final newValue = !state.isLooping;
  state = state.copyWith(isLooping: newValue);
  try {
    await _audioPlayer.setLoopMode(newValue ? LoopMode.one : LoopMode.off);
  } catch (_) {
    if (!ref.mounted || state.isClosing) return;
    state = state.copyWith(isLooping: !newValue); // roll back
  }
}

  Future<void> _cleanupOldOriginalBackups() async {
    final tempDirectory = Directory.systemTemp;
    if (!await tempDirectory.exists()) return;
    await for (final entity in tempDirectory.list()) {
      if (entity is! File) continue;
      final fileName = entity.path.split(Platform.pathSeparator).last;

      if (fileName.startsWith('flowchat_original_')) {
        await tempFileService.deleteIfExists(entity.path);
      }
    }
  }

  Future<bool> _audioFileExists(String path) async {
    final file = File(path);

    return file.exists();
  }

  void setHasUnsavedChanges(bool value) {
    if (state.isClosing) {
      return;
    }

    state = state.copyWith(hasUnsavedChanges: value);
  }

  void setActiveToolRange(AudioToolRange range) {
    state = state.copyWith(activeToolRange: range);
  }

  void clearActiveToolRange() {
    state = state.copyWith(clearActiveToolRange: true);
  }

  Future<bool> restoreOriginalAudio() async {
    if (state.isClosing || state.isPreparing) return false;
    if (_originalFilePath.isEmpty || _originalBackupPath.isEmpty) {
      return false;
    }
    final backupFile = File(_originalBackupPath);
    if (!await backupFile.exists()) {
      return false;
    }
    final outgoingPath = _filePath;
    try {
      state = state.copyWith(isPreparing: true);
      await pausePlayer();
      // Restore the original audio contents.
      await backupFile.copy(_originalFilePath);
      if (!ref.mounted || state.isClosing) return false;
      // Load the restored original file.
      _filePath = _originalFilePath;
      await _preparePlayer();
      if (!ref.mounted || state.isClosing) return false;
      state = state.copyWith(
        hasUnsavedChanges: false,
        isPreparing: false,
        clearSelectedTool: true,
        clearActiveToolRange: true,
        position: Duration.zero,
      );
      // Delete the previous edited temporary file.
      if (outgoingPath.isNotEmpty &&
          outgoingPath != _originalFilePath &&
          outgoingPath != _originalBackupPath) {
        await tempFileService.deleteIfExists(outgoingPath);
      }
      _isEdited = false;
      return true;
    } catch (e) {
      if (ref.mounted && !state.isClosing) {
        state = state.copyWith(isPreparing: false);
      }
      return false;
    }
  }
}
