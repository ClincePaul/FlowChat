import 'package:flutter/material.dart';

class AudioRangeSelectionOverlay extends StatefulWidget {
  final Duration start;
  final Duration end;
  final Duration duration;
  final Color borderColor;
  final Color handleColor;
  final Color backgroundColor;
  final ValueChanged<Duration> onStartChanged;
  final ValueChanged<Duration> onEndChanged;

  const AudioRangeSelectionOverlay({
    super.key,
    required this.start,
    required this.end,
    required this.duration,
    required this.borderColor,
    required this.handleColor,
    required this.backgroundColor,
    required this.onStartChanged,
    required this.onEndChanged,
  });

  @override
  State<AudioRangeSelectionOverlay> createState() =>
      _AudioRangeSelectionOverlayState();
}

class _AudioRangeSelectionOverlayState
    extends State<AudioRangeSelectionOverlay> {
  static const double _handleWidth = 5;
  static const double _handleHitWidth = 16;
  static const double _minGapPixels = 8;


  static const double _rangeTop = -16;
  static const double _rangeBottom = 5;
  double? _leftX;
  double? _rightX;

  // ==========================================================================
  // CONVERSION
  // ==========================================================================

  double _msToPx(
    int milliseconds,
    double width,
  ) {
    final totalMs = widget.duration.inMilliseconds;

    if (totalMs <= 0 || width <= 0) {
      return 0;
    }

    return (milliseconds / totalMs) * width;
  }

  Duration _pxToDuration(
    double pixels,
    double width,
  ) {
    final totalMs = widget.duration.inMilliseconds;

    if (totalMs <= 0 || width <= 0) {
      return Duration.zero;
    }

    final fraction = (pixels / width).clamp(
      0.0,
      1.0,
    );

    return Duration(
      milliseconds: (totalMs * fraction).round(),
    );
  }

  // ==========================================================================
  // BUILD
  // ==========================================================================

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final startX =
            _leftX ??
            _msToPx(
              widget.start.inMilliseconds,
              width,
            );

        final endX =
            _rightX ??
            _msToPx(
              widget.end.inMilliseconds,
              width,
            );

        final rangeWidth = (endX - startX).clamp(
          0.0,
          width,
        );

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // =================================================================
            // RANGE CONTAINER
            // =================================================================

            Positioned(
              left: startX,
              width: rangeWidth,
              top: _rangeTop,
              bottom: _rangeBottom,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.backgroundColor,
                    border: Border.all(color: widget.borderColor, width: 2),
                  ),
                ),
              ),
            ),

            // =================================================================
            // LEFT HANDLE
            // =================================================================

            Positioned(
              left: (startX - _handleHitWidth / 2).clamp(
                0.0,
                width - _handleHitWidth,
              ),
              top: _rangeTop,
              bottom: _rangeBottom,
              width: _handleHitWidth,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,

                onHorizontalDragStart: (_) {
                  _leftX = startX;
                },

                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _leftX = (_leftX! + details.delta.dx).clamp(
                      0.0,
                      endX - _minGapPixels,
                    );
                  });
                },

                onHorizontalDragEnd: (_) {
                  if (_leftX == null) {
                    return;
                  }

                  final newStart = _pxToDuration(
                    _leftX!,
                    width,
                  );

                  widget.onStartChanged(newStart);

                  setState(() {
                    _leftX = null;
                  });
                },

                onHorizontalDragCancel: () {
                  setState(() {
                    _leftX = null;
                  });
                },

                child: Center(
                  child: Container(
                    width: _handleWidth,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: widget.handleColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),

            // =================================================================
            // RIGHT HANDLE
            // =================================================================

            Positioned(
              left: (endX - _handleHitWidth / 2).clamp(
                0.0,
                width - _handleHitWidth,
              ),
              top: _rangeTop,
              bottom: _rangeBottom,
              width: _handleHitWidth,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,

                onHorizontalDragStart: (_) {
                  _rightX = endX;
                },

                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _rightX = (_rightX! + details.delta.dx).clamp(
                      startX + _minGapPixels,
                      width,
                    );
                  });
                },

                onHorizontalDragEnd: (_) {
                  if (_rightX == null) {
                    return;
                  }

                  final newEnd = _pxToDuration(
                    _rightX!,
                    width,
                  );

                  widget.onEndChanged(newEnd);

                  setState(() {
                    _rightX = null;
                  });
                },

                onHorizontalDragCancel: () {
                  setState(() {
                    _rightX = null;
                  });
                },

                child: Center(
                  child: Container(
                    width: _handleWidth,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: widget.handleColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}