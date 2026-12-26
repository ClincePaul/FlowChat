import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_document/collection_file_type_chip.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionFileTypeFilterBar extends StatelessWidget {
  final List<String> types;
  final String selectedType;
  final ValueChanged<String> onSelected;

  const CollectionFileTypeFilterBar({
    super.key,
    required this.types,
    required this.selectedType,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: types.length,
        separatorBuilder:  (context, index) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final type = types[index];

          return CollectionFileTypeChip(
            type: type,
            isSelected: type == selectedType,
            onTap: () => onSelected(type),
          );
        },
      ),
    );
  }
}
