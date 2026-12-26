import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'media_action.dart';

class MediaActionConfig {
  final IconData icon;
  final String label;
  final Color iconColor;

  const MediaActionConfig({
    required this.icon,
    required this.label,
    required this.iconColor,
  });
}

 Map<MediaAction, MediaActionConfig> mediaActionConfig = {
  MediaAction.view: const MediaActionConfig(
    icon: Icons.zoom_out_map,
    label: "View",
    iconColor: AppColors.view,
  ),
  MediaAction.change: const MediaActionConfig(
    icon: Icons.move_down,//MdiIcons.imagePlus,
    label: "Change",
    iconColor: AppColors.gallery,
  ),
  MediaAction.remove: const MediaActionConfig(
    icon:  Icons.delete, //MdiIcons.imageRemove,
    label: "Remove",
    iconColor: AppColors.remove,
  ),
};