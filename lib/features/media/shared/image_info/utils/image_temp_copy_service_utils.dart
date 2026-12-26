import 'dart:io';
class ImageEditTempCopyService {
  const ImageEditTempCopyService();

  Future<String> createCopy({required String sourcePath}) async {
    final sourceFile = File(sourcePath);

    if (!await sourceFile.exists()) {
      throw const FileSystemException('Original image file does not exist.');
    }

    final tempDirectory = await Directory.systemTemp.createTemp(
      'flowchat_image_edit_',
    );

    final extension = sourceFile.path.contains('.')
        ? sourceFile.path.substring(sourceFile.path.lastIndexOf('.'))
        : '.image';

    final tempFile = File('${tempDirectory.path}/editing$extension');

    await sourceFile.copy(tempFile.path);

    return tempFile.path;
  }

  Future<void> deleteCopy(String filePath) async {
    final file = File(filePath);

    if (await file.exists()) {
      await file.delete();
    }

    final directory = file.parent;

    if (await directory.exists() &&
        directory.path.contains('flowchat_image_edit_')) {
      await directory.delete();
    }
  }
}