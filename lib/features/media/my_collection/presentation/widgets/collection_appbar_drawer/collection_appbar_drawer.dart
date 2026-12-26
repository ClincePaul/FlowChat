import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flutter/material.dart';

enum CollectionSelectionAction { select, unselectAll}

Future<CollectionSelectionAction?> showCollectionOptionsDrawer({
  required BuildContext context,
  required bool hasSelection,
}) async {
  final actions = [
    DrawerAction.select,
    DrawerAction.unselectAll,
  ];

  final selectedId = await showDrawer(
    context: context,
    width: 135,
    height: 95,
    position: DrawerPosition.topRight,
    padding: const EdgeInsets.only(right: 6, top: 8),
    items: actions.map((a) => DrawerlItemMapper.map(context, a)).toList(),
  );

  if (selectedId == null) return null;

  switch (selectedId) {
    case 'select':
      return CollectionSelectionAction.select;
    case 'unselectAll':
      return CollectionSelectionAction.unselectAll;
    default:
      return null;
  }
}