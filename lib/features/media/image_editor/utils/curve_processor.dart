import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../presentation/viewmodel/curve/curve_channel.dart';

class CurveProcessor {
  const CurveProcessor._();

  // ==========================================================================
  // APPLY CURVES TO RGBA PIXELS
  // ==========================================================================

  static Uint8List apply({
    required Uint8List pixels,
    required Map<CurveChannel, List<Offset>> channels,
  }) {
    final redLut = _buildLut(channels[CurveChannel.red]);

    final greenLut = _buildLut(channels[CurveChannel.green]);

    final blueLut = _buildLut(channels[CurveChannel.blue]);

    final alphaLut = _buildLut(channels[CurveChannel.alpha]);

    final output = Uint8List.fromList(pixels);

    // RGBA
    //
    // [R][G][B][A]
    // [R][G][B][A]
    // [R][G][B][A]
    //

    for (int i = 0; i + 3 < output.length; i += 4) {
      final red = output[i];
      final green = output[i + 1];
      final blue = output[i + 2];
      final alpha = output[i + 3];

      output[i] = redLut[red];
      output[i + 1] = greenLut[green];
      output[i + 2] = blueLut[blue];
      output[i + 3] = alphaLut[alpha];
    }

    return output;
  }

  // ==========================================================================
  // BUILD LUT
  // ==========================================================================

  /// Creates a 256-entry lookup table using the EXACT same
  /// cubic Bézier curve structure used by CurveGraphPainter.
  static Uint8List _buildLut(List<Offset>? points) {
    final lut = Uint8List(256);

    if (points == null || points.isEmpty) {
      _fillIdentityLut(lut);
      return lut;
    }

    if (points.length == 1) {
      final value = _clamp01(points.first.dy);

      for (int i = 0; i < 256; i++) {
        lut[i] = (value * 255.0).round();
      }

      return lut;
    }

    final sortedPoints = List<Offset>.from(points)
      ..sort((a, b) => a.dx.compareTo(b.dx));

    for (int input = 0; input < 256; input++) {
      final x = input / 255.0;

      final y = _evaluateSmoothCurve(sortedPoints, x);

      lut[input] = (_clamp01(y) * 255.0).round();
    }

    return lut;
  }

  // ==========================================================================
  // SMOOTH CURVE
  // ==========================================================================

  /// This follows the SAME algorithm as CurveGraphPainter._createSmoothPath().
  ///
  /// For every pair:
  ///
  /// p0 -> p1 -> p2 -> p3
  ///
  /// the painter creates:
  ///
  /// controlPoint1
  /// controlPoint2
  ///
  /// and then uses:
  ///
  /// path.cubicTo(...)
  ///
  /// Here we evaluate that exact cubic Bézier mathematically.
  static double _evaluateSmoothCurve(List<Offset> points, double inputX) {
    if (points.length == 1) {
      return points.first.dy;
    }

    // ------------------------------------------------------------------------
    // Before first point
    // ------------------------------------------------------------------------

    if (inputX <= points.first.dx) {
      return points.first.dy;
    }

    // ------------------------------------------------------------------------
    // After last point
    // ------------------------------------------------------------------------

    if (inputX >= points.last.dx) {
      return points.last.dy;
    }

    // ------------------------------------------------------------------------
    // Two points
    // ------------------------------------------------------------------------

    if (points.length == 2) {
      return _linearInterpolation(points[0], points[1], inputX);
    }

    // ------------------------------------------------------------------------
    // Find the Bézier segment containing inputX.
    // ------------------------------------------------------------------------

    for (int i = 0; i < points.length - 1; i++) {
      final p0 = i == 0 ? points[i] : points[i - 1];

      final p1 = points[i];

      final p2 = points[i + 1];

      final p3 = i + 2 < points.length ? points[i + 2] : p2;

      // ----------------------------------------------------------------------
      // EXACT SAME CONTROL POINT CALCULATION
      // AS CurveGraphPainter
      // ----------------------------------------------------------------------

      final controlPoint1 = Offset(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
      );

      final controlPoint2 = Offset(
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
      );

      // ----------------------------------------------------------------------
      // Find t for the requested X.
      //
      // Bézier curves are parameterized by t, not x.
      // So we solve:
      //
      // BezierX(t) = inputX
      //
      // using binary search.
      // ----------------------------------------------------------------------

      if (inputX >= p1.dx && inputX <= p2.dx) {
        final t = _findBezierTForX(
          p1.dx,
          controlPoint1.dx,
          controlPoint2.dx,
          p2.dx,
          inputX,
        );

        return _cubicBezier(
          p1.dy,
          controlPoint1.dy,
          controlPoint2.dy,
          p2.dy,
          t,
        );
      }
    }

    // Should never normally reach here.
    return inputX;
  }

  // ==========================================================================
  // FIND BEZIER T FROM X
  // ==========================================================================

  static double _findBezierTForX(
    double x0,
    double x1,
    double x2,
    double x3,
    double targetX,
  ) {
    double low = 0.0;
    double high = 1.0;

    // ------------------------------------------------------------------------
    // Binary search.
    //
    // The editor prevents control points from crossing each other,
    // so X remains monotonic.
    // ------------------------------------------------------------------------

    for (int i = 0; i < 20; i++) {
      final middle = (low + high) / 2.0;

      final x = _cubicBezier(x0, x1, x2, x3, middle);

      if (x < targetX) {
        low = middle;
      } else {
        high = middle;
      }
    }

    return (low + high) / 2.0;
  }

  // ==========================================================================
  // CUBIC BEZIER
  // ==========================================================================

  static double _cubicBezier(
    double p0,
    double p1,
    double p2,
    double p3,
    double t,
  ) {
    final oneMinusT = 1.0 - t;

    return oneMinusT * oneMinusT * oneMinusT * p0 +
        3.0 * oneMinusT * oneMinusT * t * p1 +
        3.0 * oneMinusT * t * t * p2 +
        t * t * t * p3;
  }

  // ==========================================================================
  // LINEAR INTERPOLATION
  // ==========================================================================

  static double _linearInterpolation(Offset p1, Offset p2, double x) {
    final dx = p2.dx - p1.dx;

    if (dx.abs() < 0.000001) {
      return p1.dy;
    }

    final t = (x - p1.dx) / dx;

    return p1.dy + (p2.dy - p1.dy) * t;
  }

  // ==========================================================================
  // IDENTITY LUT
  // ==========================================================================

  static void _fillIdentityLut(Uint8List lut) {
    for (int i = 0; i < 256; i++) {
      lut[i] = i;
    }
  }

  // ==========================================================================
  // CLAMP
  // ==========================================================================

  static double _clamp01(double value) {
    return value.clamp(0.0, 1.0);
  }

  // ==========================================================================
  // IDENTITY CHECK
  // ==========================================================================

  static bool isIdentity(Map<CurveChannel, List<Offset>> channels) {
    for (final channel in CurveChannel.values) {
      final points = channels[channel];

      if (points == null) {
        continue;
      }

      if (!_isIdentityChannel(points)) {
        return false;
      }
    }

    return true;
  }

  static bool _isIdentityChannel(List<Offset> points) {
    if (points.length != 5) {
      return false;
    }

    const expected = [
      Offset(0.0, 0.0),
      Offset(0.25, 0.25),
      Offset(0.5, 0.5),
      Offset(0.75, 0.75),
      Offset(1.0, 1.0),
    ];

    for (int i = 0; i < expected.length; i++) {
      if ((points[i].dx - expected[i].dx).abs() > 0.0001 ||
          (points[i].dy - expected[i].dy).abs() > 0.0001) {
        return false;
      }
    }

    return true;
  }
}
