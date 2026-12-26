import 'app_storage_type.dart';

class CollectionItem {
  final String id;
  final String filePath;
  final String fileName;
  final AppStorageType type;
  final int size;
  final DateTime savedAt;

  const CollectionItem({
    required this.id,
    required this.filePath,
    required this.fileName,
    required this.type,
    required this.size,
    required this.savedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'filePath': filePath,
      'fileName': fileName,
      'type': type.name,
      'size': size,
      'savedAt': savedAt.toIso8601String(),
    };
  }

  factory CollectionItem.fromJson(
    Map<String, dynamic> json,
  ) {
    return CollectionItem(
      id: json['id'] as String,
      filePath: json['filePath'] as String,
      fileName: json['fileName'] as String,
      type: AppStorageType.values.byName(
        json['type'] as String,
      ),
      size: json['size'] as int,
      savedAt: DateTime.parse(
        json['savedAt'] as String,
      ),
    );
  }
}