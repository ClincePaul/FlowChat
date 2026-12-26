import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';

Duration clampPosition(Duration position , VolumeState state) {
    if (position < Duration.zero) {
      return Duration.zero;
    }
    if (position > state.duration) {
      return state.duration;
    }
    return position;
  }

String rangeKey(
    Duration start,
    Duration end,
  ) {
    return '${start.inMicroseconds}_${end.inMicroseconds}';
  }

 double clamp(
    double value,
    double min,
    double max,
  ) {
    if (value < min) {
      return min;
    }
    if (value > max) {
      return max;
    }
    return value;
  }

class VolumeRangeValues {
  final double volume;
  final double leftVolume;
  final double rightVolume;
  final double balance;
  final double stereoWidth;
  final double compressor;
  final double bass;
  final double treble;
  final bool isNormalized;

  const VolumeRangeValues({
    required this.volume,
    required this.leftVolume,
    required this.rightVolume,
    required this.balance,
    required this.stereoWidth,
    required this.compressor,
    required this.bass,
    required this.treble,
    required this.isNormalized,
  });
}
