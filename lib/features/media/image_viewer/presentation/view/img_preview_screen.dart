import 'dart:async';
import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/collection_save_utils.dart';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/share/share_utils.dart';
import 'package:flowchat/features/media/image_viewer/utils/drawer_action_utils.dart';
import 'package:flowchat/core/utils/screenshot_protection_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/features/media/image_viewer/presentation/model/image_preview_options.dart';
import 'package:flowchat/features/media/shared/image_info/image_information/image_info_sheet.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/image_viewer.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/img_preview_appbar.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/set_profile_img_btn.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/features/media/shared/image_info/utils/image_temp_copy_service_utils.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// when user first enter this screen with a new path then when user clcik edit it pass thsi path to the
// edit screen then edit screen always return a same path  /data/user/0/com.example.flowchat/cache/edited_current.jpg
// after edit no matter how many times we repete teh edit on teh same image returned path will be same which means the sended
//path is overwriting so when user leave this screen we have only 1 fiel to dispose thats why [_tempImagePath] comes in
// belwo is teh flow

// Passing image file path: /data/user/0/com.example.flowchat/app_flutter/collection/images/acc531c1-a521-4e1c-a7e2-4c2b333f4764.jpg
//                     |
//                     |
// Returned image file path: /data/user/0/com.example.flowchat/cache/edited_current.jpg
//                     |
//                     |
// Passing image file path: /data/user/0/com.example.flowchat/cache/edited_current.jpg
//                     |
//                     |
// Returned image file path: /data/user/0/com.example.flowchat/cache/edited_current.jpg

class ImagePreviewScreen extends ConsumerStatefulWidget {
  final File imageFile;
  final String? name;
  final bool? isFromOthersProfile;
  final bool? setProfileImage;
  final bool? showReplyBar;
  final ImagePreviewOptions? hideOptionsList;
  final bool? isfromCollectionScreen;

  const ImagePreviewScreen({
    super.key,
    required this.imageFile,
    this.name,
    this.isFromOthersProfile = false,
    this.setProfileImage = false,
    this.hideOptionsList,
    this.showReplyBar = false,
    this.isfromCollectionScreen = false,
  });

  @override
  ConsumerState<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends ConsumerState<ImagePreviewScreen> {
  File? currentImageFile;
  bool isEdited = false;
  String? _tempImagePath;

  @override
  void initState() {
    super.initState();
    currentImageFile = widget.imageFile;
    _configureScreenshotProtection();
  }

  Future<void> _configureScreenshotProtection() async {
    if (widget.isFromOthersProfile == true) {
      await ScreenshotProtection.enable();
    }
  }

  Future<void> handleBack() async {
    if (widget.setProfileImage == true) {
      if (!mounted) return;
      setState(() {
        currentImageFile = null;
      });
      Navigator.pop(context, null);
    } else {
      Navigator.pop(context, currentImageFile);
    }
  }

  @override
  void dispose() {
    if (widget.isFromOthersProfile == true) {
      ScreenshotProtection.disable();
    }
    // deleting the stored path (only 1 path exist for a single image ) user can edit and came back to preview screen as much as they wanted
    // belwo code will delete it when user leve teh screen ok
    final path = _tempImagePath;
    if (path != null) {
      unawaited(const ImageEditTempCopyService().deleteCopy(path));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        handleBack();
      },
      child: Scaffold(
        backgroundColor: AppThemeColors.screenBgColor(context),
        resizeToAvoidBottomInset: true,
        appBar: ImgPreviewAppbar(
          name: widget.name,
          hideOptionsList: widget.hideOptionsList,
          hideOptions:
              (currentImageFile == null && widget.isFromOthersProfile == true)
              ? true
              : false,
          onLeadingTap: () async {
            handleBack();
          },
          onSaveClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await SaveFileLocallyService.saveFileLocally(
              context: context,
              filePath: file.path,
              fileName: file.uri.pathSegments.last,
            );
          },
          onEditClicked: () async {
            await ImagePreviewActionsUtils.editImage(
              context: context,
              imageFile: currentImageFile,
              name: widget.name ?? '-',
              isFromCollectionScreen: widget.isfromCollectionScreen == true,
              onImageEdited: (file, edited) {
                if (!mounted) return;
                setState(() {
                  currentImageFile = file;
                  isEdited = edited;
                  if (edited) {
                    _tempImagePath = file.path;
                  }
                });
              },
            );
          },
          onInfoClicked: () {
            showAppBottomSheet(
              context: context,
              child: SizedBox(
                height: 500,
                child: ImageInfoOverlay(imageFile: currentImageFile!),
              ),
            );
          },
          onShareClicked: () async {
            if (currentImageFile == null) return;
            await ShareUtils.shareImage(currentImageFile!);
          },
          onCopyClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await ImagePreviewActionsUtils.copyImage(
              context: context,
              imageFile: file,
            );
          },
          onViewInGalleryClicked: () async {
            if (currentImageFile == null) return;
            const MethodChannel channel = MethodChannel(
              'flowchat/gallery_launcher',
            );
            await ImagePreviewActionsUtils.openImageInGallery(
              channel: channel,
              imageFile: currentImageFile!,
            );
          },
          onSetAsWallpaperClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await ImagePreviewActionsUtils.setAsWallpaper(
              context: context,
              imageFile: file,
            );
          },
          onSaveToCollectionClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await CollectionSaveUtils.saveFile(
              context: context,
              sourceFile: file,
              type: AppStorageType.images,
              fileName: file.uri.pathSegments.last,
              onSaved: () => ref.read(imagesViewModelProvider).loadImages(),
            );
          },
          onSetAsProfilePictureClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await ImagePreviewActionsUtils.setAsProfilePicture(
              context: context,
              ref: ref,
              imageFile: file,
            );
          },
          onExtractContentsClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            await ImagePreviewActionsUtils.extractContents(
              context: context,
              ref: ref,
              imageFile: file,
            );
          },
          onSearchInWebClicked: () async {
            final file = currentImageFile;
            if (file == null) return;
            const MethodChannel webChannel = MethodChannel(
              'flowchat/search_in_web',
            );
            final success = await ImagePreviewActionsUtils.searchInWeb(
              imageFile: file,
              webChannel: webChannel,
            );
            if (!success && context.mounted) {
              AppSoundService.play(AppSound.notification);
              AppStatusBanner.show(
                context: context,
                message: tr(context, 'search_image_failed'),
                icon: Icons.error_outline,
                position: AppStatusBannerPosition.top,
              );
            }
          },
          onDeleteClicked: () async {
             AppSoundService.play(AppSound.delete);
            setState(() {
              currentImageFile = null;
            });
            handleBack();
          },
        ),

        body: currentImageFile == null
            ? const SizedBox.shrink()
            : Column(
                children: [
                  imageViewr(currentImageFile!),

                  if (widget.setProfileImage == true) ...[
                    const SizedBox(height: AppSpacing.lgPlus),
                    setProfileImgBtn(
                      context: context,
                      onCancelPressed: () {
                        handleBack();
                      },
                      onDoneClicked: () {
                        Navigator.pop(context, currentImageFile);
                      },
                    ),
                    const SizedBox(height: AppSpacing.s),
                  ],

                  if (widget.showReplyBar == true)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: AppSpacing.sm,
                        right: AppSpacing.sm,
                        bottom: AppSpacing.sm,
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'reply',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(32),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
