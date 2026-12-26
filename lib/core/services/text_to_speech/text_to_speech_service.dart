import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsState {
  idle,
  loading,
  speaking,
}

class TextToSpeechService {
  final FlutterTts _tts = FlutterTts();

  final ValueNotifier<TtsState> state =
      ValueNotifier<TtsState>(TtsState.idle);

  late final Future<void> _initializationFuture;

  bool _isDisposed = false;

  TextToSpeechService() {
    _initializationFuture = _initialize();
  }

  Future<void> _initialize() async {
    // TTS has actually started speaking.
    _tts.setStartHandler(() {
      if (_isDisposed) return;

      state.value = TtsState.speaking;
    });

    // Speech completed normally.
    _tts.setCompletionHandler(() {
      if (_isDisposed) return;

      state.value = TtsState.idle;
    });

    // Speech was cancelled/stopped.
    _tts.setCancelHandler(() {
      if (_isDisposed) return;

      state.value = TtsState.idle;
    });

    // Something went wrong.
    _tts.setErrorHandler((message) {
      if (_isDisposed) return;

      state.value = TtsState.idle;
    });

    // Configure only once.
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);

    // Warm up the native TTS engine.
    await _tts.getLanguages;
    await _tts.getVoices;
  }

  Future<void> speak(String text) async {
    final value = text.trim();

    if (value.isEmpty || _isDisposed) {
      return;
    }

    // Wait until the TTS engine is initialized.
    await _initializationFuture;

    if (_isDisposed) return;

    // If already speaking/loading, don't start again.
    if (state.value != TtsState.idle) {
      return;
    }

    // TTS is preparing.
    state.value = TtsState.loading;

    try {
      await _tts.speak(value);
    } catch (_) {
      if (!_isDisposed) {
        state.value = TtsState.idle;
      }
    }
  }

  Future<void> stop() async {
    if (_isDisposed) return;

    // Change UI immediately.
    state.value = TtsState.idle;

    try {
      await _tts.stop();
    } catch (_) {
      // Keep the state idle even if stop fails.
    }
  }

  Future<void> toggle(String text) async {
    switch (state.value) {
      case TtsState.idle:
        await speak(text);

      case TtsState.loading:
      case TtsState.speaking:
        await stop();
    }
  }

  Future<void> dispose() async {
    if (_isDisposed) return;

    _isDisposed = true;

    try {
      await _tts.stop();
    } catch (_) {}

    state.dispose();
  }
}

