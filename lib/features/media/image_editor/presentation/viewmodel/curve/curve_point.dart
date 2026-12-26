import 'package:flutter/material.dart';

class CurvePoint {
  final Offset position;

  const CurvePoint(this.position);

  CurvePoint copyWith({
    Offset? position,
  }) {
    return CurvePoint(
      position ?? this.position,
    );
  }
}