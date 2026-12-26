import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;

class FileTypeInfo {
  final String type;
  final Color color;

  const FileTypeInfo({required this.type, required this.color});
}

class CollectionFileType {
  CollectionFileType._();

  static const FileTypeInfo _fallback = FileTypeInfo(
    type: 'FILE',
    color: Colors.black,
  );

  static const Map<String, FileTypeInfo> _fileTypes = {
    '.pdf': FileTypeInfo(type: 'PDF', color: Colors.red),
    '.doc': FileTypeInfo(type: 'DOC', color: Color.fromARGB(255, 12, 40, 119)),
    '.docx': FileTypeInfo(type: 'DOCX', color: Colors.blue),
    '.xls': FileTypeInfo(type: 'XLS', color: Color.fromARGB(255, 13, 123, 17)),
    '.xlsx': FileTypeInfo(
      type: 'XLSX',
      color: Color.fromARGB(255, 86, 190, 90),
    ),
    '.ppt': FileTypeInfo(type: 'PPT', color: Color.fromARGB(255, 230, 90, 0)),
    '.pptx': FileTypeInfo(type: 'PPTX', color: Colors.orange),
    '.txt': FileTypeInfo(
      type: 'TXT',
      color: Color.fromARGB(255, 101, 121, 134),
    ),
    '.csv': FileTypeInfo(type: 'CSV', color: Colors.teal),
    '.rtf': FileTypeInfo(type: 'RTF', color: Colors.indigo),
  };

  /// Returns type label + color for a given file name's extension.
  static FileTypeInfo fromFileName(String fileName) {
    final extension = path.extension(fileName).toLowerCase();

    if (extension.isEmpty) return _fallback;

    return _fileTypes[extension] ??
        FileTypeInfo(
          type: extension.replaceFirst('.', '').toUpperCase(),
          color: _fallback.color,
        );
  }

  /// All known filter chips ('All' + every configured type), always shown
  /// in the filter bar regardless of which documents currently exist.
  static List<String> get allFilterTypes => [
    'All',
    ..._fileTypes.values.map((info) => info.type),
  ];

  static Color colorForType(String type) {
    if (type == 'All') return Colors.grey.shade700;

    for (final info in _fileTypes.values) {
      if (info.type == type) return info.color;
    }

    return _fallback.color;
  }
}