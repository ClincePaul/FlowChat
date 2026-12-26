import 'dart:io';
import 'package:flowchat/features/media/image_editor/presentation/providers/current_image_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_action/edit_actions.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_body/edit_image_view.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_body/edit_tools_section.dart';
import 'package:flowchat/features/media/image_editor/utils/image_save_helper.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/edit/edit_header/edit_appbar.dart';

class ImageEditScreen extends ConsumerWidget {
  final File imageFile;
  final String? name;
  const ImageEditScreen({super.key, required this.imageFile, this.name});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listenManual(currentImageProvider, (previous, next) {});
    final currentImageState = ref.watch(currentImageProvider);
    final currentImage = currentImageState?.file ?? imageFile;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await handleBack(context, ref, currentImage);
      },
      child: Scaffold(
        backgroundColor: AppThemeColors.screenBgColor(context),
        appBar: EditScreenAppBar(
          imageFile: currentImage,
          name: (name?.isNotEmpty ?? false) ? name! : tr(context, 'Edit_Photo'),
          onLeadingTap: () async {
            await handleBack(context, ref, currentImage);
          },
          onImageSave: () {
            saveImage(context, ref);
          },
        ),
        body: Column(
          children: [
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: InteractiveViewer(
                scaleEnabled: false,
                panEnabled: false,
                constrained: true,
                minScale: 0.5,
                maxScale: 4,
                child: EditImagePreview(
                  imageFile: currentImage,
                  revision: currentImageState?.revision ?? 0,
                ),
              ),
            ),

            EditToolsSection(imageFile: currentImage),

            EditMainOptions(imageFile: currentImage),
          ],
        ),
      ),
    );
  }
}
