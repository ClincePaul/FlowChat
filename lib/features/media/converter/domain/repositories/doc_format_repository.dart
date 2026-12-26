
import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';

abstract class DocumentFormatRepository {
  List<DocumentOutputFormat> getFormats();
}