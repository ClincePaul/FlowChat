

import 'dart:io';
import 'dart:typed_data';
import 'package:flowchat/features/media/converter/data/services/documnet/read_functions.dart';
import 'package:flowchat/features/media/converter/data/services/documnet/write_functions.dart';
import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';
import 'package:path/path.dart' as p;

typedef DocConversionRows = List<List<String>>;

class DocumentConversionService {
  const DocumentConversionService();

  static const supportedInputs = {'pdf', 'docx', 'xlsx', 'txt', 'csv', 'rtf'};

  Future<File> convert({
    required String inputPath,
    required DocumentOutputFormat outputFormat,
    String? previousOutputPath, // earlier converted file, deleted after success
  }) async {
    final inputFile = File(inputPath);

    if (!await inputFile.exists()) {
      throw Exception('The source document does not exist.');
    }

    final inputExt = p.extension(inputPath).toLowerCase().replaceFirst('.', '');
    if (!supportedInputs.contains(inputExt)) {
      throw Exception('Unsupported source document type: .$inputExt');
    }

    final directory = p.dirname(inputPath);
    final baseName = p.basenameWithoutExtension(inputPath);
    final outputPath = p.join(directory, '$baseName${outputFormat.extension}');

    // Safety: never overwrite the original.
    if (p.equals(inputPath, outputPath)) {
      throw Exception('Output would overwrite the original file.');
    }

    final timestamp = DateTime.now().microsecondsSinceEpoch;
    final intermediateFile = File(
      p.join(
        directory,
        '.flowchat_conversion_$timestamp${outputFormat.extension}',
      ),
    );

    try {
      final rows = await _read(inputFile, inputExt);
      if (rows.every((r) => r.every((c) => c.trim().isEmpty))) {
        throw Exception('No readable text was found in this document.');
      }

      final bytes = await _write(outputFormat.id, rows);
      await intermediateFile.writeAsBytes(bytes, flush: true);

      if (!await intermediateFile.exists() ||
          await intermediateFile.length() == 0) {
        throw Exception('Conversion produced an empty or missing file.');
      }

      // Replace an older converted file with the same name, if any.
      final outputFile = File(outputPath);
      if (await outputFile.exists()) {
        await outputFile.delete();
      }
      await intermediateFile.rename(outputPath);

      // Remove the previous converted file (e.g. the .docx when moving to .xlsx).
      if (previousOutputPath != null &&
          !p.equals(previousOutputPath, inputPath) &&
          !p.equals(previousOutputPath, outputPath)) {
        await _deleteQuietly(File(previousOutputPath));
      }

      return outputFile;
    } finally {
      await _deleteQuietly(intermediateFile);
    }
  }

  // ───────────────────────── READERS ─────────────────────────
  Future<DocConversionRows> _read(File file, String ext) async {
    return await const DocumentReadService().read(file, ext);
  }

  // ───────────────────────── WRITERS ─────────────────────────

  Future<Uint8List> _write(String formatId, DocConversionRows rows) async {
    return await const DocumentWriteService().write(formatId, rows);
  }

  // ───────────────────────── HELPERS ─────────────────────────

  Future<void> _deleteQuietly(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }
}
