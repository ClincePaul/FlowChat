import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';

String? getAudioFormatId(
  String currentType,
  List<AudioOutputFormat> formats,
) {
  final normalizedType = currentType
      .trim()
      .toLowerCase()
      .replaceFirst(RegExp(r'^\.'), '');

  for (final format in formats) {
    if (format.id.toLowerCase() == normalizedType ||
        format.name.toLowerCase() == normalizedType ||
        format.extension.toLowerCase() == normalizedType) {
      return format.id;
    }
  }

  return null;
}
