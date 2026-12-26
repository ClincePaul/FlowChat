import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flutter/material.dart';

class CollectionDateGroupHeader extends StatelessWidget {
  final String title;
  final List<String> itemIds;
  final bool isSelectionMode;
  final bool Function(List<String> ids) isGroupFullySelected;
  final void Function(List<String> ids) onToggleGroupSelection;

  const CollectionDateGroupHeader({
    super.key,
    required this.title,
    required this.itemIds,
    required this.isSelectionMode,
    required this.isGroupFullySelected,
    required this.onToggleGroupSelection,
  });

  @override
  Widget build(BuildContext context) {
    final fullySelected = isSelectionMode
        ? isGroupFullySelected(itemIds)
        : false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 12.5,
              ),
        ),
        if (isSelectionMode)
          GestureDetector(
            onTap: () => onToggleGroupSelection(itemIds),
            child: Icon(
              fullySelected
                  ? Icons.check_box
                  : Icons.check_box_outline_blank,
              color: fullySelected ? Colors.blue : null,
              size: AppIconSize.iconXl,
            ),
          ),
      ],
    );
  }
}