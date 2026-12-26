import 'package:flowchat/core/services/text_to_speech/text_to_speech_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final textToSpeechProvider = Provider<TextToSpeechService>((ref) {
  final service = TextToSpeechService();

  ref.onDispose(() {
    service.dispose();
  });

  return service;
});