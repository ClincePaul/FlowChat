import 'package:flowchat/features/media/image_editor/domain/entity/edit_tool_entity.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/crop/crop_widget.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/curve/curve_widget.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/draw/draw_widget.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/tools/tune/tune_widget.dart';
import 'package:flutter/material.dart';

class ToolPlaceholderWidget extends StatelessWidget {
  final EditToolEntity tool;

  const ToolPlaceholderWidget({super.key, required this.tool});

  @override 
  Widget build(BuildContext context) {
    switch (tool.id) {
      case 'tune':
        return const TuneToolWidget();

      case 'draw':
        return const DrawingToolsWidget();

      case 'curve':
        return const CurveWidget();

      case 'crop':
        return const CropWidget();

      case 'text':
        return const Center(child: Text('Text Tool'));

      case 'expand':
        return const Center(child: Text('Expand Tool'));

      default:
        return const SizedBox.shrink();
    }
  }
}
