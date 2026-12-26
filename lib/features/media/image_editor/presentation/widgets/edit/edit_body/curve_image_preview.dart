import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/curve_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_channel.dart';
import 'package:flowchat/features/media/image_editor/utils/curve_processor.dart';
import 'package:flowchat/features/media/image_editor/utils/image_metadata_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurveImagePreview extends ConsumerStatefulWidget {
  final File imageFile;
  final int revision;

  const CurveImagePreview({
    super.key,
    required this.imageFile,
    required this.revision,
  });

  @override
  ConsumerState<CurveImagePreview> createState() => _CurveImagePreviewState();
}

class _CurveImagePreviewState extends ConsumerState<CurveImagePreview> {
  static const int _maxPreviewSize = 1200;
  static const Duration _processDelay = Duration(milliseconds: 35);
  double? _aspectRatio;
  Uint8List? _previewOriginalPixels;

  int _previewWidth = 0;
  int _previewHeight = 0;
  int _processVersion = 0;

  ui.Image? _processedImage;

  Timer? _processDebounce;
  bool _isProcessing = false;
  ProviderSubscription<Map<CurveChannel, List<Offset>>>? _curveSubscription;

  @override
  void initState() {
    super.initState();
    _listenToCurveChanges();
    _loadImage();
  }

  // ==========================================================================
  // CURVE LISTENER
  // ==========================================================================

  void _listenToCurveChanges() {
    _curveSubscription = ref.listenManual<Map<CurveChannel, List<Offset>>>(
      curveViewModelProvider.select((state) => state.channels),
      (previous, next) {
        if (!mounted) return;
        _scheduleProcessing(next);
      },
    );
  }

  // ==========================================================================
  // IMAGE LOAD
  // ==========================================================================

  Future<void> _loadImage() async {
    try {
      final bytes = await widget.imageFile.readAsBytes();
      final ratio = await ImageMetadataUtils.getAspectRatio(widget.imageFile);
      if (!mounted) return;
      final codec = await _createPreviewCodec(bytes);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final width = image.width;
      final height = image.height;

      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );

      image.dispose();
      codec.dispose();

      if (byteData == null) {
        return;
      }

      if (!mounted) return;

      _previewOriginalPixels = Uint8List.fromList(
        byteData.buffer.asUint8List(),
      );

      _previewWidth = width;
      _previewHeight = height;

      setState(() {
        _aspectRatio = ratio;
      });

      // Apply current curve immediately.
      final channels = ref.read(curveViewModelProvider).channels;

      _processCurve(channels, immediate: true);
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _aspectRatio = null;
      });
    }
  }

  // ==========================================================================
  // PREVIEW CODEC
  // ==========================================================================

  Future<ui.Codec> _createPreviewCodec(Uint8List bytes) async {
    final originalCodec = await ui.instantiateImageCodec(bytes);

    final originalFrame = await originalCodec.getNextFrame();

    final originalImage = originalFrame.image;

    final originalWidth = originalImage.width;
    final originalHeight = originalImage.height;

    originalImage.dispose();
    originalCodec.dispose();

    // ------------------------------------------------------------------------
    // Already small enough.
    // ------------------------------------------------------------------------

    if (originalWidth <= _maxPreviewSize && originalHeight <= _maxPreviewSize) {
      return ui.instantiateImageCodec(bytes);
    }

    // ------------------------------------------------------------------------
    // Calculate preview dimensions while keeping aspect ratio.
    // ------------------------------------------------------------------------

    int targetWidth;
    int targetHeight;

    if (originalWidth >= originalHeight) {
      targetWidth = _maxPreviewSize;

      targetHeight = (originalHeight * _maxPreviewSize / originalWidth).round();
    } else {
      targetHeight = _maxPreviewSize;

      targetWidth = (originalWidth * _maxPreviewSize / originalHeight).round();
    }

    return ui.instantiateImageCodec(
      bytes,
      targetWidth: targetWidth,
      targetHeight: targetHeight,
    );
  }

  void _scheduleProcessing(Map<CurveChannel, List<Offset>> channels) {
    _processDebounce?.cancel();

    _processDebounce = Timer(_processDelay, () {
      _processCurve(channels);
    });
  }

  Future<void> _processCurve(
    Map<CurveChannel, List<Offset>> channels, {
    bool immediate = false,
  }) async {
    final pixels = _previewOriginalPixels;
    if (pixels == null || _previewWidth <= 0 || _previewHeight <= 0) {
      return;
    }
    final version = ++_processVersion;
    if (mounted) {
      setState(() {
        _isProcessing = true;
      });
    }
    try {
      final sourcePixels = Uint8List.fromList(pixels);

      final processedPixels = CurveProcessor.apply(
        pixels: sourcePixels,
        channels: channels,
      );
      final image = await _createImageFromRgba(
        processedPixels,
        _previewWidth,
        _previewHeight,
      );
      if (!mounted || version != _processVersion) {
        image.dispose();
        return;
      }
      final oldImage = _processedImage;
      setState(() {
        _processedImage = image;
        _isProcessing = false;
      });

      oldImage?.dispose();
    } catch (_) {
      if (!mounted || version != _processVersion) {
        return;
      }

      setState(() {
        _isProcessing = false;
      });
    }
  }

  Future<ui.Image> _createImageFromRgba(
    Uint8List pixels,
    int width,
    int height,
  ) {
    final completer = Completer<ui.Image>();

    ui.decodeImageFromPixels(
      pixels,
      width,
      height,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    if (_aspectRatio == null) {
      return const Center(child: AppLoadingDialog(width: 80, height: 80));
    }
    final processedImage = _processedImage;
    return Center(
      child: AspectRatio(
        aspectRatio: _aspectRatio!,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (processedImage != null)
              RawImage(image: processedImage, fit: BoxFit.contain)
            else
              Image.file(widget.imageFile, fit: BoxFit.contain),
            if (_isProcessing)
              const Positioned(
                right: 6,
                top: 6,
                child: SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 1.5),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _disposeProcessedImage() {
    _processedImage?.dispose();
    _processedImage = null;
  }

  @override
  void dispose() {
    _processDebounce?.cancel();
    _processVersion++;
    _curveSubscription?.close();
    _disposeProcessedImage();
    _previewOriginalPixels = null;
    super.dispose();
  }
}
