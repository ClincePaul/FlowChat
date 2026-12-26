import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_storage/collection_category_grid.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_storage/collection_ind_storage_card.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_storage/collection_total_storage_card.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class CollectionStorageScreen extends StatefulWidget {
  final Color containerColor;
  final ValueChanged<int> onCategoryTap;
  const CollectionStorageScreen({
    super.key, 
    required this.containerColor,
    required this.onCategoryTap,
    });

  @override
  State<CollectionStorageScreen> createState() =>
      _CollectionStorageScreenState();
}

class _CollectionStorageScreenState extends State<CollectionStorageScreen> {
  final AppStorageService storageService = AppStorageService();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          top: 0,
          left: AppSpacing.smPlus,
          right: AppSpacing.smPlus,
          bottom: AppSpacing.sm,
        ),
        child: Column(
          children: [
            CollectionStorageCard(
              storageService: storageService,
              bgColor: widget.containerColor,
            ),

            const SizedBox(height: AppSpacing.lg),

            CollectionCategoryGrid(
              storageService: storageService,
              bgColor: widget.containerColor,
            ),

            const SizedBox(height: AppSpacing.lg),

            CollectionIndStorageCard(
              bgColor: widget.containerColor,
              storageService: storageService,
              onCategoryTap: widget.onCategoryTap,
            ),
           
          ],
        ),
      ),
    );
  }
}
