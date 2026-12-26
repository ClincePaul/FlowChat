import 'dart:io';
import 'dart:typed_data';

/// Joins several WAV files into one without loading them into memory.
class WavMerger {
  const WavMerger._();

  static Future<void> merge(List<String> inputs, String output) async {
    Uint8List? fmt;
    final parts = <(String, int)>[]; // (path, dataOffset)

    for (final p in inputs) {
      final raf = await File(p).open();
      try {
        final info = _parseHeader(await raf.read(1024));
        if (info == null) continue;
        fmt ??= info.$1;
        parts.add((p, info.$2));
      } finally {
        await raf.close();
      }
    }
    if (fmt == null) throw Exception('No valid WAV data');

    final headerLen = 20 + fmt.length + 8;
    final out = await File(output).open(mode: FileMode.write);
    try {
      await out.writeFrom(Uint8List(headerLen)); // placeholder
      var total = 0;
      for (final (path, offset) in parts) {
        await for (final chunk in File(path).openRead(offset)) {
          await out.writeFrom(chunk);
          total += chunk.length;
        }
      }
      await out.setPosition(0);
      await out.writeFrom(_buildHeader(fmt, total));
      await out.flush();
    } finally {
      await out.close();
    }
  }

  static Uint8List _buildHeader(Uint8List fmt, int dataLen) {
    final h = ByteData(20 + fmt.length + 8);
    void tag(int o, String s) {
      for (var i = 0; i < 4; i++) {
        h.setUint8(o + i, s.codeUnitAt(i));
      }
    }

    tag(0, 'RIFF');
    h.setUint32(4, 4 + 8 + fmt.length + 8 + dataLen, Endian.little);
    tag(8, 'WAVE');
    tag(12, 'fmt ');
    h.setUint32(16, fmt.length, Endian.little);
    final bytes = h.buffer.asUint8List();
    bytes.setRange(20, 20 + fmt.length, fmt);
    final o = 20 + fmt.length;
    tag(o, 'data');
    h.setUint32(o + 4, dataLen, Endian.little);
    return bytes;
  }

  /// Returns (fmtChunkBody, dataOffset) or null.
  static (Uint8List, int)? _parseHeader(Uint8List b) {
    if (b.length < 12) return null;
    String id(int o) => String.fromCharCodes(b.sublist(o, o + 4));
    if (id(0) != 'RIFF' || id(8) != 'WAVE') return null;

    final bd = ByteData.sublistView(b);
    Uint8List? fmt;
    var off = 12;
    while (off + 8 <= b.length) {
      final cid = id(off);
      final size = bd.getUint32(off + 4, Endian.little);
      final start = off + 8;
      if (cid == 'fmt ') {
        if (start + size > b.length) return null;
        fmt = Uint8List.fromList(b.sublist(start, start + size));
      } else if (cid == 'data') {
        return fmt == null ? null : (fmt, start);
      }
      off = start + size + (size & 1);
    }
    return null;
  }
}