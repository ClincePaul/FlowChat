import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/formatters/date_group_formatter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/animated_collection_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_date_group_header.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_image/collection_image_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_image/collection_images_skeleton.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CollectionImagesScreen extends ConsumerStatefulWidget {
  final Color containerColor;

  const CollectionImagesScreen({super.key, required this.containerColor});

  @override
  ConsumerState<CollectionImagesScreen> createState() =>
      _CollectionImagesScreenState();
}

class _CollectionImagesScreenState
    extends ConsumerState<CollectionImagesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref.read(imagesViewModelProvider).loadImages());
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(
      imagesViewModelProvider.select((vm) => vm.isLoading),
    );

    final images = ref.watch(imagesViewModelProvider.select((vm) => vm.images));

    final isSelectionMode = ref.watch(
      imagesViewModelProvider.select((vm) => vm.isSelectionMode),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          top: 0,
          left: AppSpacing.smPlus,
          right: AppSpacing.smPlus,
          bottom: AppSpacing.xxs,
        ),
        child: _buildContent(isLoading, images, isSelectionMode),
      ),
    );
  }

  Widget _buildContent(
    bool isLoading,
    List<CollectionItem> images,
    bool isSelectionMode,
  ) {
    if (isLoading) {
      return const CollectionImagesSkeleton();
    }

    if (images.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 100,
        ),
        child: EmptyState(
          title: tr(context, 'no_images_yet'),
          description: tr(context, 'images_saved_to_collection_appear_here'),
        ),
      );
    }

    return _buildImageGroups(images, isSelectionMode);
  }

Widget _buildImageGroups(List<CollectionItem> images, bool isSelectionMode) {
  final Map<DateTime, List<CollectionItem>> groups = {};

  for (final image in images) {
    final day = DateTime(
      image.savedAt.year,
      image.savedAt.month,
      image.savedAt.day,
    );

    groups.putIfAbsent(day, () => []).add(image);
  }

  final sortedDays = groups.keys.toList()..sort((a, b) => b.compareTo(a));

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: sortedDays.asMap().entries.map((entry) {
      final index = entry.key;
      final day = entry.value;
      final itemsForDay = groups[day]!;

      return Padding(
        padding: EdgeInsets.only(
          bottom: index == sortedDays.length - 1
              ? AppSpacing.s
              : AppSpacing.lgPlus,
        ),
        child: _buildDateGroup(
          title: DateGroupFormatter.getDateLabel(context, day),
          images: itemsForDay,
          isSelectionMode: isSelectionMode,
        ),
      );
    }).toList(),
  );
}
  Widget _buildDateGroup({
    required String title,
    required List<CollectionItem> images,
    required bool isSelectionMode,
  }) {
    final itemIds = images.map((image) => image.id).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CollectionDateGroupHeader(
          title: title,
          itemIds: itemIds,
          isSelectionMode: isSelectionMode,
          isGroupFullySelected: (ids) {
            return ref.watch(
              imagesViewModelProvider.select(
                (vm) => vm.isGroupFullySelected(ids),
              ),
            );
          },
          onToggleGroupSelection: (ids) {
            ref.read(imagesViewModelProvider).toggleGroupSelection(ids);
          },
        ),
        const SizedBox(height: AppSpacing.s),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: AppSpacing.sm,
            mainAxisSpacing: AppSpacing.mdPlus,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return AnimatedCollectionTile(
              index: index,
              child: CollectionImageTile(
                key: ValueKey(images[index].id),
                item: images[index],
                isSelectionMode: isSelectionMode,
              ),
            );
          },
        ),
      ],
    );
  }
}
