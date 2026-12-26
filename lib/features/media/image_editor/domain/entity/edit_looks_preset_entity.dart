class EditPresetEntity {
  final String id;
  final String name;

  final double brightness;
  final double contrast;
  final double saturation;
  final double warmth;
  final double fade;
  final double vignette;

  const EditPresetEntity({
    required this.id,
    required this.name,
    this.brightness = 0,
    this.contrast = 1,
    this.saturation = 1,
    this.warmth = 0,
    this.fade = 0,
    this.vignette = 0,
  });

  EditPresetEntity copyWith({
    String? id,
    String? name,
    double? brightness,
    double? contrast,
    double? saturation,
    double? warmth,
    double? fade,
    double? vignette,
  }) {
    return EditPresetEntity(
      id: id ?? this.id,
      name: name ?? this.name,

      brightness: brightness ?? this.brightness,

      contrast: contrast ?? this.contrast,

      saturation: saturation ?? this.saturation,

      warmth: warmth ?? this.warmth,

      fade: fade ?? this.fade,

      vignette: vignette ?? this.vignette,
    );
  }
}