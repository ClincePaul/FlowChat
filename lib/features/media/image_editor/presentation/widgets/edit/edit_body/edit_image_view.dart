import 'dart:io';
import 'package:flowchat/features/media/image_editor/presentation/providers/crop_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/curve_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/drawing_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/image_boundry_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/crop/crop_overlay.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/drawing_painter.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/image_coordinate_mapper.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_body/curve_image_preview.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_overlays.dart/vignette_overlay.dart';
import 'package:flowchat/features/media/image_editor/utils/curve_processor.dart';
import 'package:flowchat/features/media/image_editor/utils/image_filter_utils.dart';
import 'package:flowchat/features/media/image_editor/utils/image_metadata_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditImagePreview extends ConsumerStatefulWidget {
  final File imageFile;
  final int revision;

  const EditImagePreview({
    super.key,
    required this.imageFile,
    required this.revision,
  });

  @override
  ConsumerState<EditImagePreview> createState() => _EditImagePreviewState();
}

class _EditImagePreviewState extends ConsumerState<EditImagePreview> {
  double? _aspectRatio;

  @override
  void initState() {
    super.initState();
    _loadAspectRatio();
  }

  @override
  void didUpdateWidget(EditImagePreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageFile.path != widget.imageFile.path ||
        oldWidget.revision != widget.revision) {
      _loadAspectRatio();
    }
  }

  Future<void> _loadAspectRatio() async {
    final ratio = await ImageMetadataUtils.getAspectRatio(widget.imageFile);

    if (!mounted) return;

    setState(() {
      _aspectRatio = ratio;
    });

    ref.read(cropViewModelProvider.notifier).setImageAspectRatio(ratio);
  }

  Offset _mapPointerToImage({required Offset local, required Size imageSize}) {
    double x = local.dx / imageSize.width;
    double y = local.dy / imageSize.height;
    return Offset(x.clamp(0.0, 1.0), y.clamp(0.0, 1.0));
  }

  @override
  Widget build(BuildContext context) {
    final preset = ref.watch(
      editViewModelProvider.select((state) => state.currentPreset),
    );
    final drawingState = ref.watch(drawingViewModelProvider);
    final drawingVM = ref.read(drawingViewModelProvider.notifier);
    final repaintKey = ref.watch(editBoundaryKeyProvider);
    final curveState = ref.watch(curveViewModelProvider);
    final cropState = ref.watch(cropViewModelProvider);

    if (_aspectRatio == null) {
      return Center(
        child: RepaintBoundary(
          key: repaintKey,
          child: ColorFiltered(
            colorFilter: preset != null
                ? ImageFilterUtils.buildFilters(preset)
                : const ColorFilter.mode(Colors.transparent, BlendMode.srcOver),
            child: Image(
              key: ValueKey(widget.revision),
              image: FileImage(widget.imageFile),
              fit: BoxFit.contain,
            ),
          ),
        ),
      );
    }

    final bool isQuarterTurn = cropState.rotationQuarterTurns.isOdd;

    final double displayAspectRatio = isQuarterTurn
        ? 1 / _aspectRatio!
        : _aspectRatio!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final containerSize = Size(constraints.maxWidth, constraints.maxHeight);

        final imageRect = ImageCoordinateMapper.calculateImageRect(
          containerSize: containerSize,
          aspectRatio: displayAspectRatio,
        );

        final double childWidth = isQuarterTurn
            ? imageRect.height
            : imageRect.width;
        final double childHeight = isQuarterTurn
            ? imageRect.width
            : imageRect.height;

        // ======================================================================
        // IMAGE + DRAWING + VIGNETTE — this is what gets captured.
        // NO crop chrome (shade/grid/handles) in here.
        // ======================================================================
        Widget imageAndDrawing = SizedBox(
          width: childWidth,
          height: childHeight,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (!CurveProcessor.isIdentity(curveState.channels))
                  CurveImagePreview(
                    imageFile: widget.imageFile,
                    revision: widget.revision,
                  )
                else
                  ColorFiltered(
                    colorFilter: preset != null
                        ? ImageFilterUtils.buildFilters(preset)
                        : const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.srcOver,
                          ),
                    child: Image(
                      key: ValueKey(widget.revision),
                      image: FileImage(widget.imageFile),
                      fit: BoxFit.contain,
                    ),
                  ),

                Listener(
                  behavior: HitTestBehavior.opaque,
                  onPointerDown: (event) {
                    final normalized = _mapPointerToImage(
                      local: event.localPosition,
                      imageSize: Size(childWidth, childHeight),
                    );
                    drawingVM.startStroke(normalized);
                  },
                  onPointerMove: (event) {
                    final normalized = _mapPointerToImage(
                      local: event.localPosition,
                      imageSize: Size(childWidth, childHeight),
                    );
                    drawingVM.addPoint(normalized);
                  },
                  onPointerUp: (_) => drawingVM.endStroke(),
                  onPointerCancel: (_) => drawingVM.endStroke(),
                  child: CustomPaint(
                    size: Size(childWidth, childHeight),
                    painter: DrawingPainter(
                      strokes: drawingState.visibleStrokes,
                      currentStroke: drawingState.currentStroke,
                    ),
                  ),
                ),

                if (preset != null)
                  Positioned.fill(
                    child: VignetteOverlay(vignette: preset.vignette),
                  ),
              ],
            ),
          ),
        );

        Widget cropChrome = cropState.selectedPreset != null
            ? SizedBox(
                width: childWidth,
                height: childHeight,
                child: Stack(
                  children: [
                    CropOverlay(
                      cropRect: cropState.cropRect,
                      onCropChanged: (rect) {
                        ref
                            .read(cropViewModelProvider.notifier)
                            .updateCropRect(rect);
                      },
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink();

        // Apply the SAME flip/rotate to both layers so they stay aligned.
        Widget applyTransforms(Widget child) {
          Widget result = child;

          if (cropState.flipHorizontal || cropState.flipVertical) {
            result = Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..scaleByDouble(
                  cropState.flipHorizontal ? -1.0 : 1.0,
                  cropState.flipVertical ? -1.0 : 1.0,
                  1.0,
                  1.0,
                ),
              child: result,
            );
          }

          if (cropState.rotationQuarterTurns != 0) {
            result = RotatedBox(
              quarterTurns: cropState.rotationQuarterTurns,
              child: result,
            );
          }

          return result;
        }

        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Only this part is wrapped in RepaintBoundary — this is what
              // ImageExportService captures. No shade, no grid, no handles.
              RepaintBoundary(
                key: repaintKey,
                child: applyTransforms(imageAndDrawing),
              ),
              // Drawn on top for the user to see/drag, but sits OUTSIDE
              // the RepaintBoundary so it's never part of the saved file.
              applyTransforms(cropChrome),
            ],
          ),
        );
      },
    );
  }
}
