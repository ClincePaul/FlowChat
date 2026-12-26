import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';

abstract class ImageFormatRepository {
  List<ImageOutputFormat> getFormats();
}