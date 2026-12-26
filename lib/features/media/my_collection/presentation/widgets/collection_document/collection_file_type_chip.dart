import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionFileTypeChip extends StatelessWidget {
  final String type;
  final bool isSelected;
  final VoidCallback onTap;

  const CollectionFileTypeChip({
    super.key,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      color: isSelected ? AppColors.selection : null,
    );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              type,
              style: textStyle,
            ),
            if (isSelected)
              Container(
                height: 2,
                margin: const EdgeInsets.only(top: 2),
                width: type.length * 7.0,
                color: AppColors.selection,
              ),
          ],
        ),
      ),
    );
  }
}