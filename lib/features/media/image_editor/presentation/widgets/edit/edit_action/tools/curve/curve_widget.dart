import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/curve_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_channel.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_state.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_action.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_graph/curve_editor.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/presets/curve_presets.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurveWidget extends ConsumerWidget {
  const CurveWidget({super.key});

  // ===========================================================================
  // CHECK CHANNEL
  // ===========================================================================

  bool _matchesChannel(
    List<CurvePointEntity> presetPoints,
    List<Offset>? currentPoints,
  ) {
    if (currentPoints == null) {
      return false;
    }

    if (presetPoints.length != currentPoints.length) {
      return false;
    }

    for (int i = 0; i < presetPoints.length; i++) {
      final presetPoint = presetPoints[i];
      final currentPoint = currentPoints[i];

      if ((presetPoint.x - currentPoint.dx).abs() > 0.0001 ||
          (presetPoint.y - currentPoint.dy).abs() > 0.0001) {
        return false;
      }
    }

    return true;
  }

  // ===========================================================================
  // CHECK PRESET
  // ===========================================================================

  bool _matchesPreset(CurvePresetEntity preset, CurveState state) {
    return _matchesChannel(preset.red, state.channels[CurveChannel.red]) &&
        _matchesChannel(preset.green, state.channels[CurveChannel.green]) &&
        _matchesChannel(preset.blue, state.channels[CurveChannel.blue]) &&
        _matchesChannel(preset.alpha, state.channels[CurveChannel.alpha]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // -------------------------------------------------------------------------
    // Presets are static, so read is enough.
    // -------------------------------------------------------------------------

    final presets = ref.read(curvePresetsLocalDataSourceProvider).getPresets();

    // -------------------------------------------------------------------------
    // IMPORTANT:
    // Watch the curve state.
    //
    // This makes the preset selection update automatically when:
    // - preset is selected
    // - curve point is moved
    // - undo is performed
    // - redo is performed
    // - curve is reset
    // -------------------------------------------------------------------------

    final curveState = ref.watch(curveViewModelProvider);

    // -------------------------------------------------------------------------
    // Find which preset currently matches the curve.
    // -------------------------------------------------------------------------

    CurvePresetEntity? selectedPreset;

    for (final preset in presets) {
      if (_matchesPreset(preset, curveState)) {
        selectedPreset = preset;
        break;
      }
    }

    return Padding(
      padding: AppPadding.xs,
      child: SizedBox(
        height: 215, // total height of the tool area (adjust as you like)
        width: double.infinity,
        child: Column(
          children: [
            // Graph on top – takes all remaining height
            const Expanded(child: CurveEditor()),

            const SizedBox(height: AppSpacing.smPlus),

            // Presets below – fixed height, horizontal scroll
            SizedBox(
              height: 33,
              child: CurvePresetsGrid(
                presets: presets,
                selectedPreset: selectedPreset,
                onPresetSelected: (preset) {
                  ref.read(curveViewModelProvider.notifier).applyPreset(preset);
                  ref
                      .read(historyViewModelProvider.notifier)
                      .push(HistoryActionType.curve);
                },
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
        ),
      ),
    );
  }
}
