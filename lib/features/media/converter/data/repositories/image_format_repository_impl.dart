import 'package:flowchat/features/media/converter/data/data_source/image_format_local_data_source.dart';
import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import '../../domain/repositories/image_format_repository.dart';

class ImageFormatRepositoryImpl implements ImageFormatRepository {
  final ImageFormatLocalDataSource localDataSource;

  const ImageFormatRepositoryImpl({required this.localDataSource});

  @override
  List<ImageOutputFormat> getFormats() => localDataSource.getFormats();
}