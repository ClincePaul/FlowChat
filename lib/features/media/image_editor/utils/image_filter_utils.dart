import 'package:flowchat/features/media/image_editor/domain/entity/edit_looks_preset_entity.dart';
import 'package:flutter/material.dart';

class ImageFilterUtils {
  static ColorFilter buildFilters(EditPresetEntity preset) {
    final brightness = preset.brightness * 255;

    final contrast = preset.contrast;

    final saturation = preset.saturation;

    final warmth = preset.warmth;

    final fade = preset.fade;

    /// CONTRAST OFFSET
    final t = (1 - contrast) * 128;

    /// SATURATION
    final invSat = 1 - saturation;

    final r = 0.2126 * invSat;

    final g = 0.7152 * invSat;

    final b = 0.0722 * invSat;

    /// WARMTH
    final warmR = 1 + (warmth * 0.12);

    final warmB = 1 - (warmth * 0.12);

    final fadeOffset = fade * 45;

    return ColorFilter.matrix([
      /// 🔴 RED
      (r + saturation) * contrast * warmR,

      g * contrast,

      b * contrast * warmB,

      0,

      brightness + t + fadeOffset,

      /// 🟢 GREEN
      r * contrast,

      (g + saturation) * contrast,

      b * contrast,

      0,

      brightness + t + fadeOffset,

      /// 🔵 BLUE
      r * contrast,

      g * contrast,

      (b + saturation) * contrast * warmB,

      0,

      brightness + t + fadeOffset,

      /// 🟡 ALPHA
      0,
      0,
      0,
      1,
      0,
    ]);
  }
}
