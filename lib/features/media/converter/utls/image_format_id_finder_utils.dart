import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import 'package:path/path.dart' as p;

/// Maps type text ("JPEG", "image/jpeg", "JPG Image", ".tif") to a format id.
/// If the text doesn't match, falls back to the extension of [filePath].
/// Returns null if nothing matches.
String? getImageFormatId(
  String typeText,
  List<ImageOutputFormat> formats, {
  String? filePath,
}) {
  final fromText = _match(typeText, formats);
  if (fromText != null) return fromText;

  if (filePath != null && filePath.isNotEmpty) {
    return _match(p.extension(filePath), formats);
  }
  return null;
}

String? _match(String raw, List<ImageOutputFormat> formats) {
  const aliases = {
    'jpeg': 'jpg',
    'jpe': 'jpg',
    'jfif': 'jpg',
    'tif': 'tiff',
    'dib': 'bmp',
  };

  final tokens = raw
      .toLowerCase()
      .split(RegExp(r'[^a-z0-9]+'))
      .where((t) => t.isNotEmpty);

  for (final token in tokens) {
    final key = aliases[token] ?? token;
    for (final format in formats) {
      if (format.id == key || format.name.toLowerCase() == key) {
        return format.id;
      }
    }
  }
  return null;
}
