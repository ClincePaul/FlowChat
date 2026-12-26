import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/bottom_navigation_bar/app_bottom_navigation_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_floating_action_button.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_audio_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_doc_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/view/collection_audio_screen.dart';
import 'package:flowchat/features/media/my_collection/presentation/view/collection_documents_screen.dart';
import 'package:flowchat/features/media/my_collection/presentation/view/collection_images_screen.dart';
import 'package:flowchat/features/media/my_collection/presentation/view/collection_storage_screen.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_appbar_drawer/collection_appbar_drawer.dart';
import 'package:flowchat/features/media/my_collection/presentation/view_model/mixins/collection_selection_mixin.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class _SelectionTabConfig {
  final CollectionSelectionMixin Function(WidgetRef ref) read;
  final bool Function(WidgetRef ref) watchHasSelection;

  const _SelectionTabConfig({
    required this.read,
    required this.watchHasSelection,
  });
}

class CollectionHomeScreen extends ConsumerStatefulWidget {
  final int initalIndex;
  const CollectionHomeScreen({super.key, required this.initalIndex});

  @override
  ConsumerState<CollectionHomeScreen> createState() =>
      _CollectionHomeScreenState();
}

class _CollectionHomeScreenState extends ConsumerState<CollectionHomeScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initalIndex;
  }

  _SelectionTabConfig? _tabConfigFor(int index) {
    switch (index) {
      case 1: // images
        return _SelectionTabConfig(
          read: (ref) => ref.read(imagesViewModelProvider),
          watchHasSelection: (ref) => ref.watch(
            imagesViewModelProvider.select((vm) => vm.hasSelection),
          ),
        );

      case 2: // documents
        return _SelectionTabConfig(
          read: (ref) => ref.read(documentViewModelProvider),
          watchHasSelection: (ref) => ref.watch(
            documentViewModelProvider.select((vm) => vm.hasSelection),
          ),
        );

      case 4: // audio — uncomment once CollectionAudioViewModel exists
        return _SelectionTabConfig(
          read: (ref) => ref.read(audioViewModelProvider),
          watchHasSelection: (ref) =>
              ref.watch(audioViewModelProvider.select((vm) => vm.hasSelection)),
        );

      // case 5: // video — same pattern
      //   return _SelectionTabConfig(
      //     read: (ref) => ref.read(videoViewModelProvider),
      //     watchHasSelection: (ref) => ref.watch(
      //       videoViewModelProvider.select((vm) => vm.hasSelection),
      //     ),
      //   );

      default:
        return null; // this tab has no selection UI (settings, docs, messages)
    }
  }

  void _handleBack(_SelectionTabConfig? tabConfig) {
    if (tabConfig != null) {
      final viewModel = tabConfig.read(ref);

      if (viewModel.hasSelection || viewModel.isSelectionMode) {
        viewModel.unselectAll();
        return;
      }
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> titles = [
      tr(context, 'my_collections'),
      tr(context, 'images'),
      tr(context, 'documents'),
      tr(context, 'messages'),
      tr(context, 'audio'),
      tr(context, 'videos'),
    ];
    final Color containerColor = AppThemeColors.cardColor(context);
    final tabConfig = _tabConfigFor(currentIndex);
    final hasSelection = tabConfig?.watchHasSelection(ref) ?? false;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBack(tabConfig);
      },
      child: Scaffold(
        appBar: AppAppBar(
          title: titles[currentIndex],
          actions: [
            if (_buildAppBarAction(tabConfig) != null)
              _buildAppBarAction(tabConfig)!,
          ],
          onLeadingTap: () {
            _handleBack(tabConfig);
          },
        ),

        body: _buildBody(containerColor: containerColor),

        floatingActionButton: (tabConfig != null && hasSelection)
            ? AppFloatingActionButton(
                onTap: () {
                  _confirmAndDelete(tabConfig.read(ref));
                },
                heroTag: 'Delete',
                icon: Icons.delete_outline,
                backgroundColor: AppColors.remove,
                iconColor: Colors.white,
              )
            : null,

        bottomNavigationBar: AppBottomNavigationBar(
          currentIndex: currentIndex,
          screenBgColor: containerColor,

          items: [
            _navIcon(Icons.home_outlined, Icons.home, 'Home', context),
            _navIcon(Icons.image_outlined, Icons.image, 'Imgs', context),
            _navIcon(
              Icons.description_outlined,
              Icons.description,
              'Docs',
              context,
            ),
            _navIcon(Icons.message_outlined, Icons.message, 'Msgs', context),
            _navIcon(
              Icons.audio_file_outlined,
              Icons.audio_file,
              'Audio',
              context,
            ),
            _navIcon(
              Icons.video_library_outlined,
              Icons.video_library,
              'Vids',
              context,
            ),
          ],
          onIconClicked: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }

  Widget _navIcon(
    IconData outlinedIcon,
    IconData filledIcon,
    String label,
    BuildContext context,
  ) {
    final isSelected =
        currentIndex ==
        ['Home', 'Imgs', 'Docs', 'Msgs', 'Audio', 'Vids'].indexOf(label);

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        children: [
          Icon(
            isSelected ? filledIcon : outlinedIcon,
            color: isSelected
                ? Colors.blue
                : AppThemeColors.drawToolShapeIconColor(context),
            size: AppIconSize.iconXl + 1,
          ),
          const SizedBox(height: AppSpacing.xs - 1),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isSelected ? Colors.blue : null,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody({required Color containerColor}) {
    switch (currentIndex) {
      case 0:
        return CollectionStorageScreen(
          containerColor: containerColor,
          onCategoryTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        );

      case 1:
        return CollectionImagesScreen(containerColor: containerColor);

      case 2:
        return CollectionDocumentsScreen(containerColor: containerColor);

      case 3:
        return const Center(child: Text('Messages'));

      case 4:
        return CollectionAudioScreen(containerColor: containerColor);

      case 5:
        return const Center(child: Text('Videos'));

      default:
        return const SizedBox.shrink();
    }
  }

  Widget? _buildAppBarAction(_SelectionTabConfig? tabConfig) {
    if (tabConfig == null) return null;

    return IconButton(
      icon: const Icon(Icons.more_vert),
      onPressed: () => _openSelectionOptions(tabConfig.read(ref)),
    );
  }

  Future<void> _openSelectionOptions(CollectionSelectionMixin viewModel) async {
    final action = await showCollectionOptionsDrawer(
      context: context,
      hasSelection: viewModel.hasSelection,
    );

    if (!mounted || action == null) return;

    switch (action) {
      case CollectionSelectionAction.select:
        viewModel.enterSelectionMode();
        break;

      case CollectionSelectionAction.unselectAll:
        viewModel.unselectAll();
        break;
    }
  }

  void _confirmAndDelete(CollectionSelectionMixin viewModel) {
    AppWarningDialog.show(
      context: context,
      title: tr(context, "delete_collection_title"),
      message: tr(context, "coll_delete_dialogue_msg"),
      acceptText: tr(context, "delete"),
      declineText: tr(context, "close"),
      onDiscardTextColor: Colors.blue,
      onAcceptTextColor: AppColors.remove,
      onAccept: () async {
        await viewModel.deleteSelected();
      },
    );
  }
}
