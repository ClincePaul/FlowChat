import 'dart:io';
import 'dart:math' as math;
import 'package:flowchat/features/media/shared/image_info/model/image_info_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ImageInfoService {
  final File imageFile;
  ImageInfoService(this.imageFile);

  Future<ImageDimensions?> getDimensions() async {
    try {
      final Uint8List bytes = await imageFile.readAsBytes();
      final image = await decodeImageFromList(bytes);
      final dimensions = ImageDimensions(
        width: image.width,
        height: image.height,
      );
      image.dispose();
      return dimensions;
    } catch (e) {
      debugPrint('Failed to get image dimensions: $e');
      return null;
    }
  }

  String getFileName() {
    return imageFile.path.split(Platform.pathSeparator).last;
  }

  String getFileExtension() {
    final fileName = getFileName();
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == fileName.length - 1) {
      return 'Unknown';
    }
    return fileName.substring(dotIndex + 1).toUpperCase();
  }

  Future<int> getFileSize() async {
    try {
      return await imageFile.length();
    } catch (e) {
      debugPrint('Failed to get file size: $e');
      return 0;
    }
  }
 
  Future<String> getFormattedFileSize() async {
    final bytes = await getFileSize();
    return formatBytes(bytes);
  }

  String getAspectRatio({required int width, required int height}) {
    if (height == 0) {
      return '-';
    }
    final ratio = width / height;
    return ratio.toStringAsFixed(2);
  }

  String getOrientation({required int width, required int height}) {
    if (width == height) {
      return 'Square';
    }
    if (width > height) {
      return 'Landscape';
    }
    return 'Portrait';
  }

  String getMegapixels({required int width, required int height}) {
    final pixels = width * height;
    final megapixels = pixels / 1000000;

    return '${megapixels.toStringAsFixed(2)} MP';
  }

  String getTotalPixels({required int width, required int height}) {
    final pixels = width * height;

    return formatPixelCount(pixels);
  }

  Future<DateTime?> getModifiedDate() async {
    try {
      return await imageFile.lastModified();
    } catch (e) {
      debugPrint('Failed to get modified date: $e');
      return null;
    }
  }

  Future<DateTime?> getLastAccessedDate() async {
    try {
      return await imageFile.lastAccessed();
    } catch (e) {
      debugPrint('Failed to get last accessed date: $e');
      return null;
    }
  }

  String formatDate(DateTime? date) {
    if (date == null) {
      return '-';
    }
    final local = date.toLocal();
    String twoDigits(int value) {
      return value.toString().padLeft(2, '0');
    }
    return '${local.year}-'
        '${twoDigits(local.month)}-'
        '${twoDigits(local.day)} '
        '${twoDigits(local.hour)}:'
        '${twoDigits(local.minute)}';
  }

  String formatBytes(int bytes) {
    if (bytes <= 0) {
      return '0 B';
    }
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];

    final index = (math.log(bytes) / math.log(1024)).floor();

    final unitIndex = index.clamp(0, units.length - 1);

    final size = bytes / math.pow(1024, unitIndex);
    if (unitIndex == 0) {
      return '$bytes ${units[unitIndex]}';
    }
    return '${size.toStringAsFixed(2)} ${units[unitIndex]}';
  }

  String formatPixelCount(int pixels) {
    if (pixels < 1000) {
      return '$pixels pixels';
    }
    if (pixels < 1000000) {
      final value = pixels / 1000;
      return '${value.toStringAsFixed(1)}K pixels';
    }
    if (pixels < 1000000000) {
      final value = pixels / 1000000;
      return '${value.toStringAsFixed(2)}M pixels';
    }
    final value = pixels / 1000000000;
    return '${value.toStringAsFixed(2)}B pixels';
  }

  String getImageType() {
    final extension = getFileExtension().toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'JPEG';

      case 'png':
        return 'PNG';

      case 'webp':
        return 'WebP';

      case 'gif':
        return 'GIF';

      case 'bmp':
        return 'Bitmap';

      case 'heic':
        return 'HEIC';

      case 'heif':
        return 'HEIF';

      case 'tif':
      case 'tiff':
        return 'TIFF';

      case 'avif':
        return 'AVIF';

      case 'svg':
        return 'SVG';
      default:
        return extension.isEmpty ? 'Unknown' : extension.toUpperCase();
    }
  }

  String getMimeType() {
    final extension = getFileExtension().toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';

      case 'png':
        return 'image/png';

      case 'webp':
        return 'image/webp';

      case 'gif':
        return 'image/gif';

      case 'bmp':
        return 'image/bmp';

      case 'heic':
        return 'image/heic';

      case 'heif':
        return 'image/heif';

      case 'tif':
      case 'tiff':
        return 'image/tiff';

      case 'avif':
        return 'image/avif';

      case 'svg':
        return 'image/svg+xml';

      default:
        return 'image/*';
    }
  }

  String getAspectRatioName({required int width, required int height}) {
    if (height == 0) {
      return '-';
    }
    final ratio = width / height;
    const tolerance = 0.02;

    if ((ratio - 1).abs() < tolerance) {
      return '1:1';
    }
    if ((ratio - 4 / 3).abs() < tolerance) {
      return '4:3';
    }
    if ((ratio - 3 / 4).abs() < tolerance) {
      return '3:4';
    }
    if ((ratio - 3 / 2).abs() < tolerance) {
      return '3:2';
    }
    if ((ratio - 2 / 3).abs() < tolerance) {
      return '2:3';
    }
    if ((ratio - 16 / 9).abs() < tolerance) {
      return '16:9';
    }
    if ((ratio - 9 / 16).abs() < tolerance) {
      return '9:16';
    }
    if ((ratio - 5 / 4).abs() < tolerance) {
      return '5:4';
    }
    if ((ratio - 4 / 5).abs() < tolerance) {
      return '4:5';
    }
    return ratio.toStringAsFixed(2);
  }

  String getOrientationDescription({required int width, required int height}) {
    if (width == height) {
      return 'Square';
    }
    if (width > height) {
      return 'Horizontal / Landscape';
    }
    return 'Vertical / Portrait';
  }

  String getResolutionDescription({required int width, required int height}) {
    final pixels = width * height;
    if (pixels >= 100000000) {
      return 'Very High Resolution';
    }
    if (pixels >= 50000000) {
      return 'High Resolution';
    }
    if (pixels >= 20000000) {
      return 'Good Resolution';
    }
    if (pixels >= 10000000) {
      return 'Standard Resolution';
    }
    if (pixels >= 2000000) {
      return 'HD Resolution';
    }
    return 'Low Resolution';
  }

  Future<ImageInfoData?> loadImageInfo() async {
    try {
      final dimensions = await getDimensions();

      if (dimensions == null) {
        return null;
      }

      final modifiedDate = await getModifiedDate();
      final accessedDate = await getLastAccessedDate();
      final fileSize = await getFileSize();

      return ImageInfoData(
        fileName: getFileName(),
        fileType: getImageType(),
        extension: getFileExtension(),
        mimeType: getMimeType(),
        fileSize: formatBytes(fileSize),
        fileSizeBytes: fileSize,
        width: dimensions.width,
        height: dimensions.height,
        aspectRatio: getAspectRatio(
          width: dimensions.width,
          height: dimensions.height,
        ),
        aspectRatioName: getAspectRatioName(
          width: dimensions.width,
          height: dimensions.height,
        ),
        orientation: getOrientation(
          width: dimensions.width,
          height: dimensions.height,
        ),
        orientationDescription: getOrientationDescription(
          width: dimensions.width,
          height: dimensions.height,
        ),
        megapixels: getMegapixels(
          width: dimensions.width,
          height: dimensions.height,
        ),
        totalPixels: getTotalPixels(
          width: dimensions.width,
          height: dimensions.height,
        ),
        resolutionDescription: getResolutionDescription(
          width: dimensions.width,
          height: dimensions.height,
        ),
        modifiedDate: formatDate(modifiedDate),
        lastAccessedDate: formatDate(accessedDate),
      );
    } catch (e) {
      debugPrint('Failed to load image information: $e');
      return null;
    }
  }
}
