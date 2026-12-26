import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/formatters/date_group_formatter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_audio_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/animated_collection_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_audio/collection_audio_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/doc_audio_skelton_shimmer.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_date_group_header.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CollectionAudioScreen extends ConsumerStatefulWidget {
  final Color containerColor;

  const CollectionAudioScreen({super.key, required this.containerColor});

  @override
  ConsumerState<CollectionAudioScreen> createState() =>
      _CollectionAudioScreenState();
}

class _CollectionAudioScreenState extends ConsumerState<CollectionAudioScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref.read(audioViewModelProvider).loadAudio());
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(
      audioViewModelProvider.select((vm) => vm.isLoading),
    );

    final audios = ref.watch(audioViewModelProvider.select((vm) => vm.audios));

    final isSelectionMode = ref.watch(
      audioViewModelProvider.select((vm) => vm.isSelectionMode),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: AppSpacing.smPlus,
              right: AppSpacing.smPlus,
            ),
            child: _buildContent(isLoading, audios, isSelectionMode),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(
    bool isLoading,
    List<CollectionItem> audios,
    bool isSelectionMode,
  ) {
    if (isLoading) {
      return const CollectionDocumentsSkeleton();
    }

    if (audios.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 100,
        ),
        child: EmptyState(
          title: tr(context, 'no_audio_yet'),
          description: tr(context, 'audio_saved_to_collection_appear_here'),
        ),
      );
    }

    return _buildAudioGroups(audios, isSelectionMode);
  }

Widget _buildAudioGroups(List<CollectionItem> audios, bool isSelectionMode) {
  final Map<DateTime, List<CollectionItem>> groups = {};

  for (final audio in audios) {
    final day = DateTime(
      audio.savedAt.year,
      audio.savedAt.month,
      audio.savedAt.day,
    );

    groups.putIfAbsent(day, () => []).add(audio);
  }

  final sortedDays = groups.keys.toList()..sort((a, b) => b.compareTo(a));

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: sortedDays.asMap().entries.map((entry) {
      final index = entry.key;
      final day = entry.value;
      final audiosForDay = groups[day]!;

      return Padding(
        padding: EdgeInsets.only(
          bottom: index == sortedDays.length - 1
              ? 0
              : AppSpacing.lgPlus,
        ),
        child: _buildDateGroup(
          title: DateGroupFormatter.getDateLabel(context, day),
          audios: audiosForDay,
          isSelectionMode: isSelectionMode,
        ),
      );
    }).toList(),
  );
}
  Widget _buildDateGroup({
    required String title,
    required List<CollectionItem> audios,
    required bool isSelectionMode,
  }) {
    final itemIds = audios.map((audio) => audio.id).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CollectionDateGroupHeader(
          title: title,
          itemIds: itemIds,
          isSelectionMode: isSelectionMode,
          isGroupFullySelected: (ids) {
            return ref.watch(
              audioViewModelProvider.select(
                (vm) => vm.isGroupFullySelected(ids),
              ),
            );
          },
          onToggleGroupSelection: (ids) {
            ref.read(audioViewModelProvider).toggleGroupSelection(ids);
          },
        ),

        const SizedBox(height: AppSpacing.s),

        ...audios.asMap().entries.map(
          (entry) => AnimatedCollectionTile(
            index: entry.key,
            child: CollectionAudioTile(
              key: ValueKey(entry.value.id),
              item: entry.value,
              isSelectionMode: isSelectionMode,
              date: title,
            ),
          ),
        ),
      ],
    );
  }
}
