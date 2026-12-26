import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/media/media_result_handler.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_overlay/app_positioned_overlay.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_bottom_warning_dialogue.dart';
import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
import 'package:flowchat/features/media/image_viewer/presentation/view_model/ocr/ocr_state.dart';
import 'package:flowchat/features/media/image_viewer/presentation/view_model/ocr/ocr_view_model.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/ocr/ocr_text_bottom_sheet.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/set_as_profile_picture/profile_picture_option_overlay.dart.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/set_as_wallpaper/wallpaper_options_overlay.dart';
import 'package:flowchat/features/media/image_viewer/utils/wallpaper_utils.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ImagePreviewActionsUtils {
  ImagePreviewActionsUtils._();

  static Future<void> setAsWallpaper({
    required BuildContext context,
    required File imageFile,
  }) async {
    final target = await AppBottomOverlay.show<WallpaperTarget>(
      context: context,
      position: AppOverlayPosition.bottom,
      child: WallpaperOptionsOverlay(
        imageFile: imageFile,
        onSelected: (target) {
          Navigator.of(context).pop(target);
        },
      ),
    );

    if (!context.mounted || target == null) return;

    bool success = false;

    switch (target) {
      case WallpaperTarget.home:
        success = await WallpaperUtils.setHomeScreenWallpaper(imageFile);
        break;

      case WallpaperTarget.lock:
        success = await WallpaperUtils.setLockScreenWallpaper(imageFile);
        break;

      case WallpaperTarget.both:
        success = await WallpaperUtils.setBothScreenWallpaper(imageFile);
        break;
    }

    if (!context.mounted) return;

    AppSoundService.play(AppSound.notification);

    AppStatusBanner.show(
      context: context,
      message: success
          ? tr(context, 'wallpaper_set_success')
          : tr(context, 'wallpaper_set_failed'),
      icon: success ? Icons.wallpaper : Icons.error_outline,
      position: AppStatusBannerPosition.top,
    );
  }

  static Future<void> copyImage({
    required BuildContext context,
    required File imageFile,
  }) async {
    final imageBytes = await imageFile.readAsBytes();
    await FlutterClipboard.copyImage(imageBytes);

    if (!context.mounted) return;

    AppSoundService.play(AppSound.notification);

    AppStatusBanner.show(
      context: context,
      message: tr(context, "img_copy_to_clipboard"),
      icon: Icons.content_copy_rounded,
      position: AppStatusBannerPosition.top,
    );
  }

  static Future<bool> openImageInGallery({
    required File imageFile,
    required MethodChannel channel,
  }) async {
    try {
      final result = await channel.invokeMethod<bool>('openImage', {
        'imagePath': imageFile.path,
      });

      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<void> setAsProfilePicture({
    required BuildContext context,
    required WidgetRef ref,
    required File imageFile,
  }) async {
    final confirmed = await AppBottomOverlay.show<bool>(
      context: context,
      position: AppOverlayPosition.bottom,
      child: ProfilePictureOptionOverlay(
        imageFile: imageFile,
        onUpdate: () {
          Navigator.of(context).pop(true);
        },
      ),
    );

    if (!context.mounted || confirmed != true) return;
    final notifier = ref.read(profileViewModelProvider.notifier);
    final result = await notifier.handlePickedFile(imageFile);
    if (!context.mounted) return;

    handleMediaResult(
      context: context,
      result: result,
      onSuccess: (processedFile) {
        notifier.setProfileImage(processedFile);

        AppSoundService.play(AppSound.notification);

        AppStatusBanner.show(
          context: context,
          message: tr(context, "profile_picture_set_success"),
          icon: Icons.account_circle_outlined,
          position: AppStatusBannerPosition.top,
        );
      },
    );
  }

  static Future<void> extractContents({
    required BuildContext context,
    required WidgetRef ref,
    required File imageFile,
  }) async {
    await ref.read(ocrViewModelProvider.notifier).extractText(imageFile);
    if (!context.mounted) return;
    final ocrState = ref.read(ocrViewModelProvider);
    switch (ocrState.status) {
      case OcrStatus.success:
        final document = ocrState.document;
        if (document == null) return;

        showAppBottomSheet(
          context: context,
          isScrollControlled: true,
          isDismissible: false,
          enableDrag: false,
          child: SizedBox(
            height: 535,
            child: PopScope(
              canPop: false,
              child: ExtractedTextBottomSheet(document: document),
            ),
          ),
        );
        break;

      case OcrStatus.empty:
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(context, "no_text_found_in_image"),
          icon: Icons.text_snippet_outlined,
          position: AppStatusBannerPosition.top,
        );
        break;

      case OcrStatus.error:
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(context, "unable_to_extract_text"),
          icon: Icons.error_outline,
          position: AppStatusBannerPosition.top,
        );
        break;

      case OcrStatus.initial:
      case OcrStatus.loading:
        break;
    }
  }

  static Future<bool> searchInWeb({
    required File imageFile,
    required MethodChannel webChannel,
  }) async {
    if (!Platform.isAndroid) {
      return false;
    }
    try {
      final result = await webChannel.invokeMethod<bool>('searchImage', {
        'path': imageFile.path,
      });
      return result ?? false;
    } catch (e, stackTrace) {
      debugPrint('ImagePreviewActionsUtils search error: $e');
      debugPrint('StackTrace: $stackTrace');
      return false;
    }
  }


static Future<void> editImage({
  required BuildContext context,
  required File? imageFile,
  required String name,
  required bool isFromCollectionScreen,
  required void Function(File file, bool isEdited) onImageEdited,
}) async {
  if (imageFile == null) return;
  final result = await context.push<({File file, bool isEdited})>(
    RoutePaths.imageEdit,
    extra: (file: imageFile, name: name),
  );
  if (result == null || !result.isEdited) return;

  if (!context.mounted) return;

  onImageEdited(result.file, result.isEdited);

  if (isFromCollectionScreen) {
    await Future.delayed(const Duration(milliseconds: 200));

    if (!context.mounted) return;

    AppBottomOverlay.show<bool>(
      context: context,
      position: AppOverlayPosition.bottom,
      child: BottomWarningDialogue(
        messageOne: tr(context, 'edited_image_warning_messageOne'),
        messageTwo: tr(context, 'edited_image_warning_messageTwo'),
      ),
    );
  }
}

}
