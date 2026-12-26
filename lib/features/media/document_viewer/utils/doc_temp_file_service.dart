import 'dart:io';

import 'package:path/path.dart' as p;

class TempFileUtils {
  static Future<String> createTempCopy({required String sourcePath}) async {
    final sourceFile = File(sourcePath);

    if (!await sourceFile.exists()) {
      throw Exception('Source file does not exist');
    }

    final tempDirectory = await Directory.systemTemp.createTemp(
      'flowchat_converter_',
    );

    final fileName = p.basename(sourcePath);

    final tempFile = File(p.join(tempDirectory.path, fileName));

    await sourceFile.copy(tempFile.path);

    return tempFile.path;
  }
}
