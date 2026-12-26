import 'dart:io';
import 'dart:ui' as ui;
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/crop/crop_state.dart';
import 'package:path_provider/path_provider.dart';

class CropTransformUtils {
  static ui.Rect effectiveCropRect(CropState state) {
    ui.Rect rect = state.cropRect;

    if (state.flipHorizontal) {
      rect = ui.Rect.fromLTRB(1 - rect.right, rect.top, 1 - rect.left, rect.bottom);
    }
    if (state.flipVertical) {
      rect = ui.Rect.fromLTRB(rect.left, 1 - rect.bottom, rect.right, 1 - rect.top);
    }

    final turns = state.rotationQuarterTurns % 4;
    for (int i = 0; i < turns; i++) {
      rect = ui.Rect.fromLTRB(1 - rect.bottom, rect.left, 1 - rect.top, rect.right);
    }

    return rect;
  }
}

class ImageCropUtils {
  /// Crops [source] to [normalizedRect] (values 0.0–1.0) using only
  /// dart:ui — no third-party image package needed.
  static Future<File> cropToRect(File source, ui.Rect normalizedRect) async {
    final bytes = await source.readAsBytes();

    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final decoded = frame.image;

    final w = decoded.width;
    final h = decoded.height;

    final left = (normalizedRect.left * w).clamp(0, w - 1).toDouble();
    final top = (normalizedRect.top * h).clamp(0, h - 1).toDouble();
    final right = (normalizedRect.right * w).clamp(left + 1, w.toDouble());
    final bottom = (normalizedRect.bottom * h).clamp(top + 1, h.toDouble());

    final srcRect = ui.Rect.fromLTRB(left, top, right, bottom);
    final cropWidth = srcRect.width;
    final cropHeight = srcRect.height;

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    // Draw only the cropped region into a canvas sized exactly to the crop
    canvas.drawImageRect(
      decoded,
      srcRect,
      ui.Rect.fromLTWH(0, 0, cropWidth, cropHeight),
      ui.Paint(),
    );

    final picture = recorder.endRecording();
    final croppedImage = await picture.toImage(
      cropWidth.round(),
      cropHeight.round(),
    );

    final byteData = await croppedImage.toByteData(format: ui.ImageByteFormat.png);
    final pngBytes = byteData!.buffer.asUint8List();

    decoded.dispose();
    croppedImage.dispose();

    final tempDir = await getTemporaryDirectory();
    final outFile = File(
      '${tempDir.path}/cropped_current.png'
    );
    await outFile.writeAsBytes(pngBytes);
    return outFile;
  }
}

