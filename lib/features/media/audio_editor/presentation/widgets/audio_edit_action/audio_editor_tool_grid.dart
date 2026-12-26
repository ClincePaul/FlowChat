import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_action/audi_edit_tool_item.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AudioEditorToolGrid extends StatelessWidget {
  final List<AudioEditToolEntity> tools;
  final Color cardColor;
  final Color iconColor;
  final String? selectedToolId;
  final ValueChanged<AudioEditToolEntity> onToolSelected;

  const AudioEditorToolGrid({
    super.key,
    required this.tools,
    required this.cardColor,
    required this.iconColor,
    required this.selectedToolId,
    required this.onToolSelected,
  });

  @override
  Widget build(BuildContext context) {
 
    return LayoutBuilder(
      builder: (context, constraints) {
        const minItemWidth = 100.0;
        const spacing = AppSpacing.sm;

        if (tools.isEmpty) {
          return const SizedBox.shrink();
        }

        final crossAxisCount =
            ((constraints.maxWidth + spacing) /
                    (minItemWidth + spacing))
                .floor()
                .clamp(1, tools.length);

        final itemWidth =
            (constraints.maxWidth -
                    spacing * (crossAxisCount - 1)) /
                crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: tools.map((tool) {
            return SizedBox(
              width: itemWidth,
              child: AudioEditToolItem(
                cardColor: cardColor,
                icon: tool.icon,
                title: tool.labelKey,
                isSelected: selectedToolId == tool.id,
                onTap: () => onToolSelected(tool),
                iconColor: iconColor,
              ),
            );
          }).toList(),
        );
      },
    );
  }
}