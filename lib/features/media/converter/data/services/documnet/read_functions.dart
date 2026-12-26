import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:flowchat/features/media/converter/data/services/documnet/doc_conversion_service.dart';
import 'package:pdfrx/pdfrx.dart' as rx;


class DocumentReadService {
  const DocumentReadService();

  DocConversionRows _lines(List<String> lines) => lines.map((l) => [l]).toList();

  String _xmlUnescape(String s) => s
      .replaceAllMapped(
        RegExp(r'&#x([0-9a-fA-F]+);'),
        (m) => String.fromCharCode(int.parse(m.group(1)!, radix: 16)),
      )
      .replaceAllMapped(
        RegExp(r'&#(\d+);'),
        (m) => String.fromCharCode(int.parse(m.group(1)!)),
      )
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&apos;', "'")
      .replaceAll('&amp;', '&');

  int _colIndex(String letters) {
    var n = 0;
    for (final c in letters.codeUnits) {
      n = n * 26 + (c - 64);
    }
    return n - 1;
  }

  Future<DocConversionRows> read(File file, String ext) async {
    switch (ext) {
      case 'pdf':
        return readPdf(file.path);
      case 'docx':
        return _lines(readDocx(await file.readAsBytes()));
      case 'xlsx':
        return readXlsx(await file.readAsBytes());
      case 'csv':
        return parseCsv(await readText(file));
      case 'rtf':
        return _lines(readRtf(await readText(file)));
      default: // txt
        return _lines(const LineSplitter().convert(await readText(file)));
    }
  }


  Future<String> readText(File file) async {
    final text = utf8.decode(await file.readAsBytes(), allowMalformed: true);
    return text.startsWith('\uFEFF') ? text.substring(1) : text;
  }

  Future<DocConversionRows> readPdf(String path) async {
    final doc = await rx.PdfDocument.openFile(path);
    try {
      final lines = <String>[];
      for (final page in doc.pages) {
        final text = await page.loadText();
        final full = text?.fullText ?? '';
        lines.addAll(const LineSplitter().convert(full).map((e) => e.trim()));
        lines.add('');
      }
      return _lines(lines);
    } finally {
      await doc.dispose();
    }
  }

  List<String> readDocx(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final entry = archive.findFile('word/document.xml');
    if (entry == null) throw Exception('Invalid DOCX file.');
    final xml = utf8.decode(entry.content as List<int>, allowMalformed: true);

    final textRe = RegExp(r'<w:t(?:\s[^>]*)?>(.*?)</w:t>', dotAll: true);
    final result = <String>[];
    for (final para in xml.split('</w:p>')) {
      final prepared = para
          .replaceAll(RegExp(r'<w:tab\s*/>'), '<w:t>\t</w:t>')
          .replaceAll(RegExp(r'<w:br\s*/>'), '<w:t> </w:t>');
      final buffer = StringBuffer();
      for (final m in textRe.allMatches(prepared)) {
        buffer.write(_xmlUnescape(m.group(1) ?? ''));
      }
      result.add(buffer.toString());
    }
    if (result.isNotEmpty && result.last.isEmpty) result.removeLast();
    return result;
  }

  DocConversionRows readXlsx(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);

    String? readEntry(String name) {
      final f = archive.findFile(name);
      if (f == null) return null;
      return utf8.decode(f.content as List<int>, allowMalformed: true);
    }

    final tRe = RegExp(r'<t(?:\s[^>]*)?>(.*?)</t>', dotAll: true);

    // Shared strings table.
    final shared = <String>[];
    final ssXml = readEntry('xl/sharedStrings.xml');
    if (ssXml != null) {
      final siRe = RegExp(r'<si\b[^>]*>(.*?)</si>', dotAll: true);
      for (final si in siRe.allMatches(
        ssXml.replaceAll('<si/>', '<si></si>'),
      )) {
        final b = StringBuffer();
        for (final t in tRe.allMatches(si.group(1) ?? '')) {
          b.write(_xmlUnescape(t.group(1) ?? ''));
        }
        shared.add(b.toString());
      }
    }

    // First worksheet.
    var sheetXml = readEntry('xl/worksheets/sheet1.xml');
    if (sheetXml == null) {
      final names =
          archive.files
              .where(
                (f) =>
                    f.isFile &&
                    f.name.startsWith('xl/worksheets/') &&
                    f.name.endsWith('.xml'),
              )
              .map((f) => f.name)
              .toList()
            ..sort();
      if (names.isEmpty) throw Exception('Invalid XLSX file.');
      sheetXml = readEntry(names.first);
    }

    final rowRe = RegExp(r'<row\b[^>]*?(?:/>|>(.*?)</row>)', dotAll: true);
    final cellRe = RegExp(r'<c\s([^>]*?)(?:/>|>(.*?)</c>)', dotAll: true);
    final refRe = RegExp(r'\br="([A-Z]+)\d+"');
    final typeRe = RegExp(r'\bt="([^"]*)"');
    final vRe = RegExp(r'<v>(.*?)</v>', dotAll: true);

    final rows = <List<String>>[];
    for (final rm in rowRe.allMatches(sheetXml ?? '')) {
      final cells = <String>[];
      for (final cm in cellRe.allMatches(rm.group(1) ?? '')) {
        final attrs = cm.group(1) ?? '';
        final inner = cm.group(2) ?? '';
        final type = typeRe.firstMatch(attrs)?.group(1);

        String value;
        if (type == 'inlineStr') {
          value = tRe
              .allMatches(inner)
              .map((m) => _xmlUnescape(m.group(1) ?? ''))
              .join();
        } else {
          final v = vRe.firstMatch(inner)?.group(1) ?? '';
          if (type == 's') {
            final idx = int.tryParse(v);
            value = (idx != null && idx < shared.length) ? shared[idx] : '';
          } else if (type == 'b') {
            value = v == '1' ? 'TRUE' : 'FALSE';
          } else {
            value = _xmlUnescape(v);
          }
        }

        final ref = refRe.firstMatch(attrs);
        if (ref != null) {
          final col = _colIndex(ref.group(1)!);
          while (cells.length < col) {
            cells.add('');
          }
        }
        cells.add(value);
      }
      rows.add(cells);
    }
    return rows;
  }

  DocConversionRows parseCsv(String text) {
    final firstLine = text.split('\n').first;
    final delimiter =
        ';'.allMatches(firstLine).length > ','.allMatches(firstLine).length
        ? ';'
        : ',';

    final rows = <List<String>>[];
    var row = <String>[];
    final cell = StringBuffer();
    var inQuotes = false;

    for (var i = 0; i < text.length; i++) {
      final ch = text[i];
      if (inQuotes) {
        if (ch == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            cell.write('"');
            i++;
          } else {
            inQuotes = false;
          }
        } else {
          cell.write(ch);
        }
      } else if (ch == '"') {
        inQuotes = true;
      } else if (ch == delimiter) {
        row.add(cell.toString());
        cell.clear();
      } else if (ch == '\n' || ch == '\r') {
        if (ch == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
        row.add(cell.toString());
        cell.clear();
        rows.add(row);
        row = <String>[];
      } else {
        cell.write(ch);
      }
    }
    if (cell.isNotEmpty || row.isNotEmpty) {
      row.add(cell.toString());
      rows.add(row);
    }
    return rows;
  }

  // ---- RTF (small brace-aware parser) ----
  List<String> readRtf(String rtf) {
    final out = StringBuffer();
    final stack = <bool>[];
    var skip = false;
    final destRe = RegExp(
      r'\\(fonttbl|colortbl|stylesheet|info|pict|header|footer)\b',
    );
    final wordRe = RegExp(r'\\([a-zA-Z]+)(-?\d+)? ?');
    var i = 0;

    while (i < rtf.length) {
      final ch = rtf[i];
      if (ch == '{') {
        stack.add(skip);
        i++;
        if (rtf.startsWith(r'\*', i) || destRe.matchAsPrefix(rtf, i) != null) {
          skip = true;
        }
      } else if (ch == '}') {
        skip = stack.isNotEmpty ? stack.removeLast() : false;
        i++;
      } else if (ch == '\\') {
        if (i + 1 >= rtf.length) break;
        final next = rtf[i + 1];
        if (next == '\\' || next == '{' || next == '}') {
          if (!skip) out.write(next);
          i += 2;
        } else if (next == "'") {
          if (i + 4 <= rtf.length) {
            final code = int.tryParse(rtf.substring(i + 2, i + 4), radix: 16);
            if (!skip && code != null) out.writeCharCode(code);
          }
          i += 4;
        } else {
          final m = wordRe.matchAsPrefix(rtf, i);
          if (m == null) {
            i += 2;
            continue;
          }
          final word = m.group(1)!;
          final arg = m.group(2);
          i = m.end;
          if (skip) continue;
          if (word == 'par' || word == 'line') {
            out.write('\n');
          } else if (word == 'tab') {
            out.write('\t');
          } else if (word == 'u' && arg != null) {
            var code = int.parse(arg);
            if (code < 0) code += 65536;
            out.writeCharCode(code);
            if (i < rtf.length && rtf[i] == '?') i++; // skip fallback char
          }
        }
      } else {
        if (!skip && ch != '\r' && ch != '\n') out.write(ch);
        i++;
      }
    }
    return const LineSplitter()
        .convert(out.toString())
        .map((e) => e.trim())
        .toList();
  }
}
