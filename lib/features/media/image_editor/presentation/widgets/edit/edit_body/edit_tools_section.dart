import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/media_edit_providers.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/looks/edit_looks_options.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/tool_placeholder_widget.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';

class EditToolsSection extends ConsumerWidget {
  final File imageFile;

  const EditToolsSection({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// ONLY listen to looks state
    final showLooks = ref.watch(
      editViewModelProvider.select((s) => s.showLooks),
    );

    /// ONLY listen to selected tool id (not full object)
    final selectedTool = ref.watch(
      editViewModelProvider.select((s) => s.selectedTool),
    );

    /// 1. LOOKS UI
    if (showLooks) {
      return _LooksSection(imageFile);
    }

    /// 2. TOOL UI
    if (selectedTool != null) {
      return _ToolSection(tool: selectedTool);
    }
    return const SizedBox.shrink();
  }
}


class _LooksSection extends StatelessWidget {
  final File imageFile;
  const _LooksSection(this.imageFile);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.lg),

        StaggeredSlideFade(
          delay: 1 * AppMotion.staggerUnit,
          child: LooksOptionsRow(
            imageFile: imageFile, // remove dependency if possible
          ),
        ),
      ],
    );
  }
}


class _ToolSection extends StatelessWidget {
  final dynamic tool;

  const _ToolSection({required this.tool});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.md),

        StaggeredSlideFade(
          key: ValueKey(tool.id),
          delay: 3 * AppMotion.staggerUnit,
          child: ToolPlaceholderWidget(tool: tool),
        ),
      ],
    );
  }
}
