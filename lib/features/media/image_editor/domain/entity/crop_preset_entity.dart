class CropPresetEntity {
  final String id;
  final String name;
  final double? aspectRatio;

  const CropPresetEntity({
    required this.id,
    required this.name,
    this.aspectRatio,
  });
}
