enum AudioEditToolType {
  mute,
  trim,
  cut,
  reverse,
  volume,
  fadeIn,
  fadeOut,
  speed,
  merge,
}

extension AudioEditToolTypeExtension on AudioEditToolType {
  String get id {
    switch (this) {
      case AudioEditToolType.mute:
        return 'mute';

      case AudioEditToolType.trim:
        return 'trim';

      case AudioEditToolType.cut:
        return 'cut';

      case AudioEditToolType.reverse:
        return 'reverse';

      case AudioEditToolType.volume:
        return 'volume';

      case AudioEditToolType.fadeIn:
        return 'fadein';

      case AudioEditToolType.fadeOut:
        return 'fadeout';

      case AudioEditToolType.speed:
        return 'speed';

      case AudioEditToolType.merge:
        return 'merge';
    }
  }
}

extension AudioEditToolIdExtension on String {
  AudioEditToolType? get audioEditToolType {
    for (final tool in AudioEditToolType.values) {
      if (tool.id == this) {
        return tool;
      }
    }

    return null;
  }
}