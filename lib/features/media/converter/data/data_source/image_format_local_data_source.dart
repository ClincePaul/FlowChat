import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import 'package:flutter/material.dart';

class ImageFormatLocalDataSource {
  const ImageFormatLocalDataSource();

  List<ImageOutputFormat> getFormats() {
    return const [
      ImageOutputFormat(
        id: 'jpg', //jpeg
        name: 'JPG',
        extension: '.jpg',
        description: 'jpg_desc',
        icon: Icons.image_rounded,
        mimeType: 'image/jpeg',
      ),
      ImageOutputFormat(
        id: 'png',
        name: 'PNG',
        extension: '.png',
        description: 'png_desc',
        icon: Icons.layers_rounded,
        mimeType: 'image/png',
        supportsTransparency: true,
      ),
      ImageOutputFormat(
        id: 'webp',
        name: 'WEBP',
        extension: '.webp',
        description: 'webp_desc',
        icon: Icons.web_rounded,
        mimeType: 'image/webp',
        supportsTransparency: true,
      ),
      ImageOutputFormat(
        id: 'gif',
        name: 'GIF',
        extension: '.gif',
        description: 'gif_desc',
        icon: Icons.gif_box_rounded,
        mimeType: 'image/gif',
        supportsTransparency: true,
      ),
      ImageOutputFormat(
        id: 'bmp',
        name: 'BMP',
        extension: '.bmp',
        description: 'bmp_desc',
        icon: Icons.grid_on_rounded,
        mimeType: 'image/bmp',
      ),
      ImageOutputFormat(
        id: 'ico',
        name: 'ICO',
        extension: '.ico',
        description: 'ico_desc',
        icon: Icons.app_shortcut_rounded,
        mimeType: 'image/x-icon',
        supportsTransparency: true,
      ),
    ];
  }
}