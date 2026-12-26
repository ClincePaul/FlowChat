import 'dart:convert';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:flowchat/features/media/converter/data/services/documnet/doc_conversion_service.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class DocumentWriteService {
  const DocumentWriteService();
  static final _numberRe = RegExp(r'^-?(0|[1-9]\d{0,14})(\.\d{1,15})?$');
  String _joinRow(List<String> row, String sep) {
    var end = row.length;
    while (end > 0 && row[end - 1].trim().isEmpty) {
      end--;
    }
    return row.sublist(0, end).join(sep);
  }

  String _xmlEscape(String s) => s
      // Control characters are illegal in XML (PDF text often contains them).
      .replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), '')
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');

  ArchiveFile _file(String name, String content) =>
      ArchiveFile.bytes(name, utf8.encode(content));


  Future<Uint8List> write(String formatId, DocConversionRows rows) async {
    switch (formatId.toLowerCase()) {
      case 'pdf':
        return _writePdf(rows); //_writePdf(rows);
      case 'docx':
        return _writeDocx(rows);
      case 'xlsx':
        return _writeXlsx(rows);
      case 'csv':
        return _writeCsv(rows);
      case 'rtf':
        return Uint8List.fromList(utf8.encode(_buildRtf(rows)));
      case 'txt':
        return Uint8List.fromList(
          utf8.encode(rows.map((r) => _joinRow(r, '\t')).join('\n')),
        );
      default:
        throw Exception('Unsupported output format: $formatId');
    }
  }

  String _colName(int index) {
    var n = index + 1;
    final chars = <String>[];
    while (n > 0) {
      chars.add(String.fromCharCode(65 + (n - 1) % 26));
      n = (n - 1) ~/ 26;
    }
    return chars.reversed.join();
  }

  String _csvCell(String v) {
    final needsQuotes =
        v.contains(',') ||
        v.contains('"') ||
        v.contains('\n') ||
        v.contains('\r');
    return needsQuotes ? '"${v.replaceAll('"', '""')}"' : v;
  }

  // Future<Uint8List> _writePdf(DocConversionRows rows) async {
  //   pw.Font? font;
  //   try {
  //     final data = await rootBundle.load(_fontAsset);
  //     font = pw.Font.ttf(data);
  //   } catch (_) {
  //     font = null; // falls back to Helvetica (Latin only)
  //   }

  //   final doc = pw.Document(
  //     theme: font != null
  //         ? pw.ThemeData.withFont(
  //             base: font, bold: font, italic: font, boldItalic: font)
  //         : null,
  //   );

  //   final lines = rows.map((r) => _joinRow(r, '    ')).toList();

  //   doc.addPage(
  //     pw.MultiPage(
  //       pageFormat: PdfPageFormat.a4,
  //       margin: const pw.EdgeInsets.all(40),
  //       maxPages: 2000, // default is 20, which throws on longer documents
  //       build: (_) => [
  //         for (final text in lines)
  //           text.trim().isEmpty
  //               ? pw.SizedBox(height: 10)
  //               : pw.Paragraph(
  //                   text: text,
  //                   style: const pw.TextStyle(fontSize: 12, lineSpacing: 2),
  //                   margin: const pw.EdgeInsets.only(bottom: 6),
  //                 ),
  //       ],
  //     ),
  //   );
  //   return doc.save();
  // }

  Future<Uint8List> _writePdf(DocConversionRows rows) async {
  final doc = pw.Document();

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(40),
      maxPages: 2000,
      build: (context) => [
        ...rows.map(
          (row) => pw.Paragraph(
            text: _joinRow(row, ' | '),
          ),
        ),
      ],
    ),
  );

  return doc.save();
}

  Uint8List _writeDocx(DocConversionRows rows) {
    final body = StringBuffer();
    for (final row in rows) {
      final text = _joinRow(row, '    ');
      if (text.isEmpty) {
        body.write('<w:p/>');
      } else {
        body.write(
          '<w:p><w:r><w:t xml:space="preserve">${_xmlEscape(text)}</w:t></w:r></w:p>',
        );
      }
    }

    const contentTypes =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>'
        '</Types>';

    const rels =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>'
        '</Relationships>';

    final document =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
        '<w:body>$body</w:body></w:document>';

    final archive = Archive()
      ..addFile(_file('[Content_Types].xml', contentTypes))
      ..addFile(_file('_rels/.rels', rels))
      ..addFile(_file('word/document.xml', document));

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  Uint8List _writeXlsx(DocConversionRows rows) {
    final sheet = StringBuffer();
    for (var r = 0; r < rows.length; r++) {
      final cells = StringBuffer();
      for (var c = 0; c < rows[r].length; c++) {
        var v = rows[r][c];
        if (v.isEmpty) continue;
        if (v.length > 32767) v = v.substring(0, 32767); // Excel cell limit
        final ref = '${_colName(c)}${r + 1}';
        if (_numberRe.hasMatch(v)) {
          cells.write('<c r="$ref"><v>$v</v></c>');
        } else {
          cells.write(
            '<c r="$ref" t="inlineStr"><is><t xml:space="preserve">${_xmlEscape(v)}</t></is></c>',
          );
        }
      }
      sheet.write('<row r="${r + 1}">$cells</row>');
    }

    const contentTypes =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
        '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
        '<Default Extension="xml" ContentType="application/xml"/>'
        '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
        '</Types>';

    const rels =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
        '</Relationships>';

    const workbook =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
        '<sheets><sheet name="Sheet1" sheetId="1" r:id="rId1"/></sheets></workbook>';

    const workbookRels =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
        '</Relationships>';

    final sheetXml =
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
        '<sheetData>$sheet</sheetData></worksheet>';

    final archive = Archive()
      ..addFile(_file('[Content_Types].xml', contentTypes))
      ..addFile(_file('_rels/.rels', rels))
      ..addFile(_file('xl/workbook.xml', workbook))
      ..addFile(_file('xl/_rels/workbook.xml.rels', workbookRels))
      ..addFile(_file('xl/worksheets/sheet1.xml', sheetXml));

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  Uint8List _writeCsv(DocConversionRows rows) {
    final text = rows.map((r) => r.map(_csvCell).join(',')).join('\r\n');
    // UTF-8 BOM so Excel shows non-English text correctly.
    return Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(text)]);
  }

  String _buildRtf(DocConversionRows rows) {
    final buffer = StringBuffer(r'{\rtf1\ansi\deff0 ');
    for (final row in rows) {
      for (final cu in _joinRow(row, '    ').codeUnits) {
        if (cu == 0x5C || cu == 0x7B || cu == 0x7D) {
          buffer.write('\\${String.fromCharCode(cu)}');
        } else if (cu > 127) {
          buffer.write('\\u${cu > 32767 ? cu - 65536 : cu}?');
        } else {
          buffer.writeCharCode(cu);
        }
      }
      buffer.write(r'\par ');
    }
    buffer.write('}');
    return buffer.toString();
  }
}
