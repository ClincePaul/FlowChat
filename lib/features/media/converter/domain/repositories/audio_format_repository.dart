import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';

abstract class AudioFormatRepository {
  List<AudioOutputFormat> getFormats();
}