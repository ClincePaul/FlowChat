import 'package:flowchat/features/media/image_editor/data/models/edit_tool_model.dart';
import 'package:flutter/material.dart';

class EditToolsLocalDataSource {
  EditToolsLocalDataSource();

  List<EditToolModel> getTools() {
    return const [
      EditToolModel(
        id: 'tune',
        labelKey: 'edit_tool_tune',
        icon: Icons.tune,
      ),

      EditToolModel(
        id: 'draw',
        labelKey: 'edit_tool_draw',
        icon: Icons.brush,
      ),

      EditToolModel(
        id: 'curve',
        labelKey: 'edit_tool_curve',
        icon: Icons.show_chart,
      ),

      EditToolModel(
        id: 'crop',
        labelKey: 'edit_tool_crop',
        icon: Icons.crop,
      ),


      EditToolModel(
        id: 'lens',
        labelKey: 'edit_tool_lens',
        icon: Icons.lens_blur,
      ),

      EditToolModel(
        id: 'brush',
        labelKey: 'edit_tool_brush',
        icon: Icons.format_paint,
      ),


      EditToolModel(
        id: 'text',
        labelKey: 'edit_tool_text',
        icon: Icons.text_fields,
      ),

      EditToolModel(
        id: 'frame',
        labelKey: 'edit_tool_frame',
        icon: Icons.wallpaper,
      ),
    ];
  }
}