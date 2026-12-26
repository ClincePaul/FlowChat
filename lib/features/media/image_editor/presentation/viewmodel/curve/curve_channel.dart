import 'package:flutter/material.dart';

enum CurveChannel { red, green, blue, alpha }

extension CurveChannelExtension on CurveChannel {
  Color get color {
    switch (this) {
      case CurveChannel.red:
        return Colors.red;

      case CurveChannel.green:
        return Colors.green;

      case CurveChannel.blue:
        return Colors.blue;

      case CurveChannel.alpha:
        return const Color(0xFF8E8E93);
    }
  }

  String get label {
    switch (this) {

      case CurveChannel.red:
        return 'Red';

      case CurveChannel.green:
        return 'Green';

      case CurveChannel.blue:
        return 'Blue';

      case CurveChannel.alpha:
        return 'Alpha';
    }
  }
}
