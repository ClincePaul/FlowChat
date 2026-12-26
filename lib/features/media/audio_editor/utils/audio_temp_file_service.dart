import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AudioTempFileService {
  const AudioTempFileService();

  Future<String> createOutputPath(String inputPath, String prefix) async {
    final tempDir = await getTemporaryDirectory(); // OS-scoped, never scanned by Collection
    final extension = _extension(inputPath);
    final timestamp = DateTime.now().microsecondsSinceEpoch;
    return '${tempDir.path}/audio_editor_${prefix}_$timestamp$extension';
  }

  String _extension(String path) {
    final fileName = File(path).uri.pathSegments.last;
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex == -1) return '.m4a';
    return fileName.substring(dotIndex).toLowerCase();
  }

  Future<void> deleteIfExists(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
  
}