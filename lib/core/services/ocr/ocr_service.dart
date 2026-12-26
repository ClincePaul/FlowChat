import 'dart:io';
import 'package:flowchat/features/media/image_viewer/data/models/ocr_model.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrService {
  OcrService();

  final TextRecognizer _textRecognizer =
      TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  Future<OcrDocument> extractText(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);

      final recognizedText =
          await _textRecognizer.processImage(inputImage);

      return _buildDocument(recognizedText);
    } catch (e) {
      throw Exception('Failed to extract text from image');
    }
  }


OcrDocument _buildDocument(
  RecognizedText recognizedText,
) {
  final lines = <_OcrLine>[];

  for (final block in recognizedText.blocks) {
    for (final line in block.lines) {
      final text = line.text.trim();

      if (text.isEmpty) {
        continue;
      }

      final box = line.boundingBox;

      lines.add(
        _OcrLine(
          text: text,
          top: box.top,
          left: box.left,
          width: box.width,
          height: box.height,
          centerY: box.center.dy,
        ),
      );
    }
  }

  if (lines.isEmpty) {
    return const OcrDocument(
      blocks: [],
    );
  }

  /*
   * STEP 1
   *
   * Sort approximately from top to bottom.
   */
  lines.sort(
    (a, b) => a.centerY.compareTo(b.centerY),
  );

  /*
   * STEP 2
   *
   * Group lines that visually belong
   * to the same horizontal row.
   */
  final rows = <List<_OcrLine>>[];

  for (final line in lines) {
    if (rows.isEmpty) {
      rows.add([line]);
      continue;
    }

    final currentRow = rows.last;

    final rowCenterY =
        currentRow
                .map((item) => item.centerY)
                .reduce((a, b) => a + b) /
            currentRow.length;

    final averageHeight =
        currentRow
                .map((item) => item.height)
                .reduce((a, b) => a + b) /
            currentRow.length;

    /*
     * Use text height as the tolerance.
     *
     * This prevents a long line with a different
     * bounding-box height from being incorrectly
     * ordered before/after another line.
     */
    final tolerance = averageHeight * 0.6;

    if ((line.centerY - rowCenterY).abs() <= tolerance) {
      currentRow.add(line);
    } else {
      rows.add([line]);
    }
  }

  /*
   * STEP 3
   *
   * Sort each visual row from left → right.
   */
  for (final row in rows) {
    row.sort(
      (a, b) => a.left.compareTo(b.left),
    );
  }

  /*
   * STEP 4
   *
   * Sort the rows from top → bottom.
   */
  rows.sort((a, b) {
    final aCenter =
        a.map((line) => line.centerY).reduce(
              (x, y) => x + y,
            ) /
            a.length;

    final bCenter =
        b.map((line) => line.centerY).reduce(
              (x, y) => x + y,
            ) /
            b.length;

    return aCenter.compareTo(bCenter);
  });

  /*
   * STEP 5
   *
   * Convert each visual row into an OCR block.
   */
  final blocks = <OcrBlock>[];

  for (final row in rows) {
    final rowText = row
        .map((line) => line.text)
        .join(' ')
        .trim();

    if (rowText.isEmpty) {
      continue;
    }

    blocks.add(
      OcrBlock(
        text: _cleanText(rowText),
        type: OcrBlockType.paragraph,
      ),
    );
  }

  return OcrDocument(
    blocks: blocks,
  );
}
 
  String _cleanText(String text) {
    return text
        .replaceAll(
          RegExp(r'[ \t]+\n'),
          '\n',
        )
        .replaceAll(
          RegExp(r'[ \t]{2,}'),
          ' ',
        )
        .replaceAll(
          RegExp(r'\n{3,}'),
          '\n\n',
        )
        .trim();
  }

  Future<void> dispose() async {
    await _textRecognizer.close();
  }
}

class _OcrLine {
  final String text;
  final double top;
  final double left;
  final double width;
  final double height;
  final double centerY;

  const _OcrLine({
    required this.text,
    required this.top,
    required this.left,
    required this.width,
    required this.height,
    required this.centerY,
  });
}

