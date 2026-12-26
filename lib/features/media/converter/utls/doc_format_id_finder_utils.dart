import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';

String? getDocumentFormatId(
  String currentType,
  List<DocumentOutputFormat> formats,
) {
  final normalizedType =
      currentType.trim().toLowerCase().replaceFirst(RegExp(r'^\.'), '');

  // "htm" is the same format as "html".
  final type = normalizedType == 'htm' ? 'html' : normalizedType;

  for (final format in formats) {
    if (format.id.toLowerCase() == type ||
        format.name.toLowerCase() == type ||
        format.extension.toLowerCase() == type) {
      return format.id;
    }
  }
  return null;
}