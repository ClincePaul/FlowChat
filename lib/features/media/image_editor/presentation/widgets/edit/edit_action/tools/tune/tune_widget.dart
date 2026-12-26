import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/tune/tune_tool_item.dart';
import 'package:flowchat/theme/App_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TuneToolWidget extends ConsumerStatefulWidget {
  const TuneToolWidget({super.key});

  @override
  ConsumerState<TuneToolWidget> createState() => _TuneToolWidgetState();
}

class _TuneToolWidgetState extends ConsumerState<TuneToolWidget> {
  int _tab = 0; // 0 = Basic, 1 = Adjustments, 2 = Vignette

  static const _tabs = ['Basic', 'Adjustments', 'Vignette'];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(editViewModelProvider);
    final vm = ref.read(editViewModelProvider.notifier);
    final preset = state.currentPreset;

    if (preset == null) return const SizedBox.shrink();

    final items = [
      _TuneItem(
        'brightness',
        preset.brightness,
        -0.35,
        0.35,
        (v) => vm.updateTuneValue(brightness: v),
      ),
      _TuneItem(
        'contrast',
        preset.contrast,
        0.7,
        1.6,
        (v) => vm.updateTuneValue(contrast: v),
      ),
      _TuneItem(
        'saturation',
        preset.saturation,
        0,
        2,
        (v) => vm.updateTuneValue(saturation: v),
      ),
      _TuneItem(
        'warmth',
        preset.warmth,
        -1,
        1,
        (v) => vm.updateTuneValue(warmth: v),
      ),
      _TuneItem('fade', preset.fade, 0, 1, (v) => vm.updateTuneValue(fade: v)),
      _TuneItem(
        'vignette',
        preset.vignette,
        0,
        1,
        (v) => vm.updateTuneValue(vignette: v),
      ),
    ];

    // Basic: brightness, contrast | Adjustments: saturation, warmth, fade | Vignette: vignette
    final visible = switch (_tab) {
      0 => items.sublist(0, 2),
      1 => items.sublist(2, 5),
      _ => items.sublist(5, 6),
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < _tabs.length; i++)
              Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.xs,
                  bottom: AppSpacing.s,
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _tab = i),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _tabs[i],
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: AppThemeColors.diminishedTxt(context),
                        ),
                      ),
                      const SizedBox(
                        height: AppSpacing.xs,
                      ), // gap between text and underline
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut,
                        height: 2,
                        width: _tab == i ? 32 : 0,
                        color: AppThemeColors.diminishedTxt(context),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),

        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final item in visible)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s,
                    vertical: AppSpacing.xs,
                  ),
                  child: TuneSliderItem(
                    key: ValueKey('tune_${item.id}'),
                    label: tr(context, 'tune_${item.id}'),
                    value: item.value,
                    min: item.min,
                    max: item.max,
                    onChanged: item.onChanged,
                    onChangeEnd: (_) => vm.commitTuneChanges(),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }
}

class _TuneItem {
  final String id;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const _TuneItem(this.id, this.value, this.min, this.max, this.onChanged);
}
