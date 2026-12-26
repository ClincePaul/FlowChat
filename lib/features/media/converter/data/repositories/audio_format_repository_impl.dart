import 'package:flowchat/features/media/converter/data/data_source/audio_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';
import '../../domain/repositories/audio_format_repository.dart';

class AudioFormatRepositoryImpl implements AudioFormatRepository {
  final AudioFormatLocalDataSource localDataSource;

  const AudioFormatRepositoryImpl({
    required this.localDataSource,
  });

  @override
  List<AudioOutputFormat> getFormats() {
    return localDataSource.getFormats();
  }
}