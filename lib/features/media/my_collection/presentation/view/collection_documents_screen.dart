import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/formatters/date_group_formatter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_doc_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/animated_collection_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/doc_audio_skelton_shimmer.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_date_group_header.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_document/collection_doc_tile.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_document/collection_file_type.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_document/collection_file_type_filter_bar.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CollectionDocumentsScreen extends ConsumerStatefulWidget {
  final Color containerColor;

  const CollectionDocumentsScreen({super.key, required this.containerColor});

  @override
  ConsumerState<CollectionDocumentsScreen> createState() =>
      _CollectionDocumentsScreenState();
}

class _CollectionDocumentsScreenState
    extends ConsumerState<CollectionDocumentsScreen> {
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref.read(documentViewModelProvider).loadDocuments());
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(
      documentViewModelProvider.select((vm) => vm.isLoading),
    );

    final documents = ref.watch(
      documentViewModelProvider.select((vm) => vm.documents),
    );

    final isSelectionMode = ref.watch(
      documentViewModelProvider.select((vm) => vm.isSelectionMode),
    );

    final showFilterBar = !isLoading && documents.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showFilterBar)
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.smPlus,
              right: AppSpacing.smPlus,
              top: 0,
            ),
            child: IgnorePointer(
              ignoring: isSelectionMode,
              child: Opacity(
                opacity: isSelectionMode ? 0.5 : 1.0,
                child: _buildFilterBar(),
              ),
            ),
          ),

        if (showFilterBar) const SizedBox(height: AppSpacing.md),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: AppSpacing.smPlus,
              right: AppSpacing.smPlus,
            ),
            child: _buildContent(isLoading, documents, isSelectionMode),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    return CollectionFileTypeFilterBar(
      types: CollectionFileType.allFilterTypes,
      selectedType: _selectedFilter,
      onSelected: (type) => setState(() => _selectedFilter = type),
    );
  }

  Widget _buildContent(
    bool isLoading,
    List<CollectionItem> documents,
    bool isSelectionMode,
  ) {
    if (isLoading) {
      return const CollectionDocumentsSkeleton();
    }

    if (documents.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 100,
        ),
        child: EmptyState(
          title: tr(context, 'no_documents_yet'),
          description: tr(context, 'documents_saved_to_collection_appear_here'),
        ),
      );
    }

    final filteredDocuments = _selectedFilter == 'All'
        ? documents
        : documents
              .where(
                (doc) =>
                    CollectionFileType.fromFileName(doc.fileName).type ==
                    _selectedFilter,
              )
              .toList();

    if (filteredDocuments.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 100,
        ),
        child: EmptyState(
          title: tr(context, 'no_documents_yet'),
          description: tr(context, 'no_documents_match_this_filter'),
        ),
      );
    }

    return _buildDocumentGroups(filteredDocuments, isSelectionMode);
  }

  Widget _buildDocumentGroups(
    List<CollectionItem> documents,
    bool isSelectionMode,
  ) {
    final Map<DateTime, List<CollectionItem>> groups = {};

    for (final document in documents) {
      final day = DateTime(
        document.savedAt.year,
        document.savedAt.month,
        document.savedAt.day,
      );

      groups.putIfAbsent(day, () => []).add(document);
    }

    final sortedDays = groups.keys.toList()..sort((a, b) => b.compareTo(a));

    return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: sortedDays.asMap().entries.map((entry) {
    final index = entry.key;
    final day = entry.value;
    final documentsForDay = groups[day]!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: index == sortedDays.length - 1
            ? 0
            : AppSpacing.lgPlus,
      ),
      child: _buildDateGroup(
        title: DateGroupFormatter.getDateLabel(context, day),
        documents: documentsForDay,
        isSelectionMode: isSelectionMode,
      ),
    );
  }).toList(),
);
  }

  Widget _buildDateGroup({
    required String title,
    required List<CollectionItem> documents,
    required bool isSelectionMode,
  }) {
    final itemIds = documents.map((document) => document.id).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CollectionDateGroupHeader(
          title: title,
          itemIds: itemIds,
          isSelectionMode: isSelectionMode,
          isGroupFullySelected: (ids) {
            return ref.watch(
              documentViewModelProvider.select(
                (vm) => vm.isGroupFullySelected(ids),
              ),
            );
          },
          onToggleGroupSelection: (ids) {
            ref.read(documentViewModelProvider).toggleGroupSelection(ids);
          },
        ),

        const SizedBox(height: AppSpacing.s),

        ...documents.asMap().entries.map(
          (entry) => AnimatedCollectionTile(
            index: entry.key,
            child: CollectionDocumentTile(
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
