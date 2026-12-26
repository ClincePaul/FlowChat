
import 'package:flowchat/features/media/converter/data/data_source/audio_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/data/services/audio/audio_conversion_service.dart';
import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/audio/audio_format_state.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/audio/audio_format_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioFormatLocalDataSourceProvider =
    Provider.autoDispose<AudioFormatLocalDataSource>(
  (ref) => const AudioFormatLocalDataSource(),
);

final audioFormatProvider = Provider.autoDispose<List<AudioOutputFormat>>(
  (ref) {
    final dataSource = ref.watch(
      audioFormatLocalDataSourceProvider,
    );

    return dataSource.getFormats();
  },
);


final audioFormatViewModelProvider = NotifierProvider.autoDispose<
    AudioFormatViewModel, AudioFormatState>(
  AudioFormatViewModel.new,
);


final audioConversionServiceProvider = Provider.autoDispose<AudioConversionService>(
  (ref) => const AudioConversionService(),
);
