import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_storage/collection_category_card.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class CollectionCategoryGrid extends StatefulWidget {
  final AppStorageService storageService;
  final Color bgColor;

  const CollectionCategoryGrid({
    super.key,
    required this.storageService,
    required this.bgColor,
  });

  @override
  State<CollectionCategoryGrid> createState() => _CollectionCategoryGridState();
}

class _CollectionCategoryGridState extends State<CollectionCategoryGrid> {
  int imageCount = 0;
  int documentCount = 0;
  int messageCount = 0;
  int audioCount = 0;
  int videoCount = 0;

  @override
  void initState() {
    super.initState();
    _loadStorageStats();
  }

  Future<void> _loadStorageStats() async {
    try {
      final stats = await widget.storageService.getStorageStats();

      if (!mounted) return;

      setState(() {
        imageCount = stats.imagesCount;
        documentCount = stats.documentsCount;
        messageCount = 0;
        audioCount = stats.audioCount;
        videoCount = stats.videosCount;
      });
    } catch (e) {
       //
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      CollectionCategory(
        title:tr(context,'images'),
        count: imageCount,
        icon: Icons.image_outlined,
        iconColor: AppColors.gallery,
      ),
      CollectionCategory(
        title: tr(context, 'documents'),
        count: documentCount,
        icon: Icons.description_outlined,
        iconColor: AppColors.document,
      ),
      CollectionCategory(
        title: tr(context, 'messages'),
        count: messageCount,
        icon: Icons.message_outlined,
        iconColor: AppColors.poll,
      ),
      CollectionCategory(
        title: tr(context, 'audio'),
        count: audioCount,
        icon: Icons.audio_file_outlined,
        iconColor: AppColors.audio,
      ),
      CollectionCategory(
        title: tr(context, 'videos'),
        count: videoCount,
        icon: Icons.video_library_outlined,
        iconColor: AppColors.video,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.sm;

        final width = constraints.maxWidth;

        final crossAxisCount = width >= 700
            ? 5
            : width >= 500
            ? 4
            : 3;

        final itemWidth =
            (width - (spacing * (crossAxisCount - 1))) / crossAxisCount;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: 1.12,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return CollectionCategoryCard(
              bgColor: widget.bgColor,
              category: category,
              width: itemWidth,
            );
          },
        );
      },
    );
  }
}
