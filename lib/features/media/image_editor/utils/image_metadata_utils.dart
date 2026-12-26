import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';

class ImageMetadataUtils {
  static Future<double> getAspectRatio(File file) async {
    final image = FileImage(file);
    final stream = image.resolve(const ImageConfiguration());

    final completer = Completer<double>();

    late ImageStreamListener listener;

    listener = ImageStreamListener(
      (info, _) {
        completer.complete(
          info.image.width / info.image.height,
        );
        stream.removeListener(listener);
      },
    );

    stream.addListener(listener);

    return completer.future;
  }
}