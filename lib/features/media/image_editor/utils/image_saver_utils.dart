import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';

class ImageSaverUtils {
  /// Captures the [boundaryKey]'s RepaintBoundary and saves it as a PNG file.
  /// Returns the absolute path of the saved file, or null if it fails.
  static Future<String?> captureAndSave(GlobalKey boundaryKey) async {
    try {
      final boundary =
          boundaryKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) {
        debugPrint('Error: boundary is null');
        return null;
      }
      await WidgetsBinding.instance.endOfFrame;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) {
        debugPrint('Error: byteData is null');
        return null;
      }

      final Uint8List pngBytes = byteData.buffer.asUint8List();
      final tempDir = await getTemporaryDirectory();
      //final file = File('${tempDir.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png');
      final file = File('${tempDir.path}/edited_current.png');
      await file.writeAsBytes(pngBytes, flush: true);
      await FileImage(file).evict();

      return file.path;
    } catch (e) {
      debugPrint('Error in captureAndSave: $e');
      return null;
    }
  }
}
