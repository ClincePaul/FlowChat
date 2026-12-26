import 'package:flowchat/features/media/image_editor/presentation/providers/curve_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_action.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/curve_graph_widget/graph_painter.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/r_g_b_a_channel_selector.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurveEditor extends ConsumerWidget {
  const CurveEditor({super.key});
@override
Widget build(BuildContext context, WidgetRef ref) {
  final theme = Theme.of(context);

  final state = ref.watch(curveViewModelProvider);
  final viewModel = ref.read(curveViewModelProvider.notifier);

  return Column(
    children: [
      // Channel selector – top left, outside the graph
      Align(
        alignment: Alignment.centerRight,
        child: ChannelSelector(
          selectedChannel: state.selectedChannel,
          onChanged: (channel) => viewModel.selectChannel(channel),
        ),
      ),

    const SizedBox(height : AppSpacing.xs),

      // Graph – takes the remaining height
      Expanded(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final graphSize = constraints.biggest;

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanStart: (details) {
                final index = _findNearestPoint(
                  position: details.localPosition,
                  size: graphSize,
                  points: state.selectedPoints,
                );
                if (index == null) return;
                viewModel.selectPoint(index);
              },
              onPanUpdate: (details) {
                final index = state.selectedPointIndex;
                if (index == null) return;

                final points = state.selectedPoints;
                if (points.isEmpty) return;

                viewModel.updatePoint(
                  index: index,
                  position: _toNormalizedPoint(
                    details.localPosition,
                    graphSize,
                    index,
                    points,
                  ),
                );
              },
              onPanEnd: (_) {
                viewModel.endDragging();
                ref
                    .read(historyViewModelProvider.notifier)
                    .push(HistoryActionType.curve);
              },
              child: CustomPaint(
                painter: CurveGraphPainter(
                  context: context,
                  channels: state.channels,
                  selectedChannel: state.selectedChannel,
                  selectedPointIndex: state.selectedPointIndex,
                  theme: theme,
                ),
                child: const SizedBox.expand(),
              ),
            );
          },
        ),
      ),
    ],
  );
}


  int? _findNearestPoint({
    required Offset position,
    required Size size,
    required List<Offset> points,
  }) {
    const double hitRadius = 20.0;

    int? nearestIndex;
    double nearestDistance = double.infinity;

    for (int i = 0; i < points.length; i++) {
      final point = _toCanvasPoint(points[i], size);
      final distance = (point - position).distance;

      if (distance <= hitRadius && distance < nearestDistance) {
        nearestDistance = distance;
        nearestIndex = i;
      }
    }

    return nearestIndex;
  }

  Offset _toCanvasPoint(Offset normalized, Size size) {
    return Offset(
      normalized.dx * size.width,
      (1.0 - normalized.dy) * size.height,
    );
  }

  Offset _toNormalizedPoint(
    Offset position,
    Size size,
    int index,
    List<Offset> points,
  ) {
    // ------------------------------------------------------------
    // X
    // ------------------------------------------------------------

    double x = position.dx / size.width;

    x = x.clamp(0.0, 1.0);

    // Don't allow points to cross each other.
    if (index > 0) {
      x = x.clamp(points[index - 1].dx + 0.01, 1.0);
    }

    if (index < points.length - 1) {
      x = x.clamp(0.0, points[index + 1].dx - 0.01);
    }

    // ------------------------------------------------------------
    // Y
    // ------------------------------------------------------------

    double y = 1.0 - (position.dy / size.height);

    y = y.clamp(0.0, 1.0);

    return Offset(x, y);
  }
}
