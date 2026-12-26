import 'dart:io';

class AudioProcessingService {
  const AudioProcessingService();

  Future<void> replaceOriginalFile({
    required String originalPath,
    required String editedPath,
  }) async {
    final editedFile = File(editedPath);

    if (!await editedFile.exists()) {
      throw Exception('Edited audio file does not exist.');
    }

    if (originalPath == editedPath) {
      return;
    }

    final tempReplacementPath = '$originalPath.audio_editor_tmp';

    try {
      // Remove an old temporary replacement if one exists.
      await _deleteIfExists(tempReplacementPath);

      // Copy the latest edited file beside the original.
      await editedFile.copy(tempReplacementPath);

      final replacementFile = File(tempReplacementPath);

      // Replace the original file.
      await _deleteIfExists(originalPath);

      await replacementFile.rename(originalPath);

      // The edited temporary file is no longer needed.
      await _deleteIfExists(editedPath);
    } catch (e) {
      // Clean up the temporary replacement if something failed.
      await _deleteIfExists(tempReplacementPath);

      rethrow;
    }
  }

  Future<void> _deleteIfExists(String path) async {
    final file = File(path);

    if (await file.exists()) {
      await file.delete();
    }
  }
}
