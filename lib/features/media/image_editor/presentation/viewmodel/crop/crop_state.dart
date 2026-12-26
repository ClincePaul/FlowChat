import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flutter/material.dart';

enum CropActiveButton { crop, flip, rotateLeft, rotateRight }
@immutable
class CropState {
  final bool flipHorizontal;
  final bool flipVertical;
  final int rotationQuarterTurns;
  final CropPresetEntity? selectedPreset;
  final double? imageAspectRatio;
  final Rect cropRect;
  final CropActiveButton activeButton;

  const CropState({
    this.flipHorizontal = false,
    this.flipVertical = false,
    this.rotationQuarterTurns = 0,
    this.selectedPreset,
    this.imageAspectRatio,
    this.cropRect = const Rect.fromLTRB(
      0.0,
      0.0,
      1.0,
      1.0,
    ),
    this.activeButton = CropActiveButton.crop,
  });

  CropState copyWith({
    bool? flipHorizontal,
    bool? flipVertical,
    int? rotationQuarterTurns,
    CropPresetEntity? selectedPreset,
    double? imageAspectRatio,
    Rect? cropRect,
    bool clearPreset = false,
    CropActiveButton? activeButton,
  }) {
    return CropState(
      flipHorizontal:
          flipHorizontal ?? this.flipHorizontal,
      flipVertical:
          flipVertical ?? this.flipVertical,
      rotationQuarterTurns:
          rotationQuarterTurns ?? this.rotationQuarterTurns,
      selectedPreset:
          clearPreset ? null : (selectedPreset ?? this.selectedPreset),
       imageAspectRatio:
          imageAspectRatio ?? this.imageAspectRatio,
      cropRect:
          cropRect ?? this.cropRect,
       activeButton: activeButton ?? this.activeButton,
    );
  }

  bool get isRotated => rotationQuarterTurns.isOdd;

  bool get hasCrop =>
      cropRect != const Rect.fromLTRB(0, 0, 1, 1);

  bool get hasTransform =>
      flipHorizontal ||
      flipVertical ||
      rotationQuarterTurns != 0 ||
      selectedPreset?.aspectRatio != null;
}