import 'package:flowchat/features/media/converter/data/data_source/image_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/data/services/image/image_conversion_service.dart';
import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/image/image_format_state.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/image/image_format_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final imageFormatLocalDataSourceProvider =
    Provider.autoDispose<ImageFormatLocalDataSource>(
  (ref) => const ImageFormatLocalDataSource(),
);

final imageFormatProvider = Provider.autoDispose<List<ImageOutputFormat>>(
  (ref) => ref.watch(imageFormatLocalDataSourceProvider).getFormats(),
);

final imageFormatViewModelProvider =
    NotifierProvider.autoDispose<ImageFormatViewModel, ImageFormatState>(
  ImageFormatViewModel.new,
);

final imageConversionServiceProvider =
    Provider.autoDispose<ImageConversionService>(
  (ref) => const ImageConversionService(),
);