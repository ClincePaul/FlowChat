import 'package:flutter/material.dart';

class CropOverlay extends StatefulWidget {
  final Rect cropRect;
  final ValueChanged<Rect> onCropChanged;

  const CropOverlay({
    super.key,
    required this.cropRect,
    required this.onCropChanged,
  });

  @override
  State<CropOverlay> createState() => _CropOverlayState();
}

class _CropOverlayState extends State<CropOverlay> {
  late Rect _cropRect;

  Offset? _lastPosition;

  CropHandle? _activeHandle;

  bool _isMoving = false;

  @override
  void initState() {
    super.initState();
    _cropRect = widget.cropRect;
  }

  @override
  void didUpdateWidget(CropOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.cropRect != widget.cropRect &&
        _activeHandle == null &&
        !_isMoving) {
      _cropRect = widget.cropRect;
    }
  }

  // ==========================================================================
  // BUILD
  // ==========================================================================

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;

          final pixelRect = Rect.fromLTRB(
            _cropRect.left * size.width,
            _cropRect.top * size.height,
            _cropRect.right * size.width,
            _cropRect.bottom * size.height,
          );

          return Stack(
            children: [
              // ==============================================================
              // DARK OUTSIDE AREA
              // ==============================================================
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _CropShadePainter(cropRect: pixelRect),
                  ),
                ),
              ),

              // ==============================================================
              // GRID
              // ==============================================================
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _CropGridPainter(cropRect: pixelRect),
                  ),
                ),
              ),

              // ==============================================================
              // MOVE CROP AREA
              // ==============================================================
              Positioned.fromRect(
                rect: pixelRect,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,

                  onPanStart: (details) {
                    _isMoving = true;
                    _lastPosition = details.localPosition;
                  },

                  onPanUpdate: (details) {
                    if (_lastPosition == null) {
                      return;
                    }

                    final dx = details.delta.dx / size.width;

                    final dy = details.delta.dy / size.height;

                    final width = _cropRect.width;
                    final height = _cropRect.height;

                    double left = _cropRect.left + dx;

                    double top = _cropRect.top + dy;

                    left = left.clamp(0.0, 1.0 - width);

                    top = top.clamp(0.0, 1.0 - height);

                    _cropRect = Rect.fromLTWH(left, top, width, height);

                    _lastPosition = details.localPosition;

                    setState(() {});
                  },

                  onPanEnd: (_) {
                    _finishDrag();
                  },

                  onPanCancel: _finishDrag,

                  child: const SizedBox.expand(),
                ),
              ),

              // ==============================================================
              // CORNER HANDLES
              // ==============================================================
              _buildHandle(
                size: size,
                position: pixelRect.topLeft,
                handle: CropHandle.topLeft,
              ),

              _buildHandle(
                size: size,
                position: pixelRect.topRight,
                handle: CropHandle.topRight,
              ),

              _buildHandle(
                size: size,
                position: pixelRect.bottomLeft,
                handle: CropHandle.bottomLeft,
              ),

              _buildHandle(
                size: size,
                position: pixelRect.bottomRight,
                handle: CropHandle.bottomRight,
              ),
            ],
          );
        },
      ),
    );
  }

  // ==========================================================================
  // HANDLE
  // ==========================================================================

  Widget _buildHandle({
    required Size size,
    required Offset position,
    required CropHandle handle,
  }) {
    const touchSize = 36.0;

    return Positioned(
      left: position.dx - touchSize / 2,
      top: position.dy - touchSize / 2,
      width: touchSize,
      height: touchSize,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,

        onPanStart: (_) {
          _activeHandle = handle;
        },

        onPanUpdate: (details) {
          final dx = details.delta.dx / size.width;

          final dy = details.delta.dy / size.height;

          _resizeCrop(handle: handle, dx: dx, dy: dy);
        },

        onPanEnd: (_) {
          _finishDrag();
        },

        onPanCancel: _finishDrag,

        child: CustomPaint(painter: _CropCornerPainter(handle: handle)),
      ),
    );
  }

  // ==========================================================================
  // RESIZE
  // ==========================================================================

  void _resizeCrop({
    required CropHandle handle,
    required double dx,
    required double dy,
  }) {
    const minimumSize = 0.08;

    double left = _cropRect.left;
    double top = _cropRect.top;
    double right = _cropRect.right;
    double bottom = _cropRect.bottom;

    switch (handle) {
      case CropHandle.topLeft:
        left = (left + dx).clamp(0.0, right - minimumSize);

        top = (top + dy).clamp(0.0, bottom - minimumSize);
        break;

      case CropHandle.topRight:
        right = (right + dx).clamp(left + minimumSize, 1.0);

        top = (top + dy).clamp(0.0, bottom - minimumSize);
        break;

      case CropHandle.bottomLeft:
        left = (left + dx).clamp(0.0, right - minimumSize);

        bottom = (bottom + dy).clamp(top + minimumSize, 1.0);
        break;

      case CropHandle.bottomRight:
        right = (right + dx).clamp(left + minimumSize, 1.0);

        bottom = (bottom + dy).clamp(top + minimumSize, 1.0);
        break;
    }

    _cropRect = Rect.fromLTRB(left, top, right, bottom);

    setState(() {});
  }

  // ==========================================================================
  // FINISH
  // ==========================================================================

  void _finishDrag() {
    if (_activeHandle == null && !_isMoving) {
      return;
    }

    _activeHandle = null;
    _isMoving = false;
    _lastPosition = null;

    // Only now update Riverpod.
    widget.onCropChanged(_cropRect);
  }
}

// ============================================================================
// HANDLE TYPE
// ============================================================================

enum CropHandle { topLeft, topRight, bottomLeft, bottomRight }

// ============================================================================
// CORNER PAINTER
// ============================================================================

class _CropCornerPainter extends CustomPainter {
  final CropHandle handle;

  const _CropCornerPainter({required this.handle});

  @override
  void paint(Canvas canvas, Size size) {
    const color = Colors.white;

    const strokeWidth = 3.0;

    const length = 13.0;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    final path = Path();

    switch (handle) {
      case CropHandle.topLeft:
        path
          ..moveTo(size.width / 2 + length, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2 + length);
        break;

      case CropHandle.topRight:
        path
          ..moveTo(size.width / 2 - length, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2 + length);
        break;

      case CropHandle.bottomLeft:
        path
          ..moveTo(size.width / 2 + length, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2 - length);
        break;

      case CropHandle.bottomRight:
        path
          ..moveTo(size.width / 2 - length, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2)
          ..lineTo(size.width / 2, size.height / 2 - length);
        break;
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CropCornerPainter oldDelegate) {
    return oldDelegate.handle != handle;
  }
}

// ============================================================================
// SHADE
// ============================================================================

class _CropShadePainter extends CustomPainter {
  final Rect cropRect;

  const _CropShadePainter({required this.cropRect});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withValues(alpha: 0.6);

    final path = Path()..fillType = PathFillType.evenOdd;

    path.addRect(Offset.zero & size);

    path.addRect(cropRect);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CropShadePainter oldDelegate) {
    return oldDelegate.cropRect != cropRect;
  }
}

// ============================================================================
// GRID
// ============================================================================

class _CropGridPainter extends CustomPainter {
  final Rect cropRect;

  const _CropGridPainter({required this.cropRect});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..strokeWidth = 0.8;

    final thirdWidth = cropRect.width / 3;

    final thirdHeight = cropRect.height / 3;

    // Vertical lines
    canvas.drawLine(
      Offset(cropRect.left + thirdWidth, cropRect.top),
      Offset(cropRect.left + thirdWidth, cropRect.bottom),
      paint,
    );

    canvas.drawLine(
      Offset(cropRect.left + thirdWidth * 2, cropRect.top),
      Offset(cropRect.left + thirdWidth * 2, cropRect.bottom),
      paint,
    );

    // Horizontal lines
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + thirdHeight),
      Offset(cropRect.right, cropRect.top + thirdHeight),
      paint,
    );

    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + thirdHeight * 2),
      Offset(cropRect.right, cropRect.top + thirdHeight * 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(_CropGridPainter oldDelegate) {
    return oldDelegate.cropRect != cropRect;
  }
}
