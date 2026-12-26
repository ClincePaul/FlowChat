import 'dart:io';
import 'package:flowchat/core/constants/media/media_type.dart';
import 'package:flowchat/core/models/media/media_result.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/media/media_flow.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
import 'package:flowchat/core/utils/media/media_result_handler.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/authentication/profile/profile_viewmodel.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/circle_btn.dart';
import 'package:flowchat/features/auth/presentation/widgets/authentication/profile/profile_avatar.dart';
import 'package:flowchat/features/media/image_viewer/presentation/model/image_preview_options.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileHeader extends ConsumerWidget {
  final VoidCallback onBackClicked;
  const ProfileHeader({
    super.key,
    required this.onBackClicked,
    });

  Future<void> handleEditedFile({
    required BuildContext context,
    required File editedFile,
    required ProfileViewModel notifier,
  }) async {
    final result = await notifier.handlePickedFile(editedFile);

    if (!context.mounted) return;

    handleMediaResult(
      context: context,
      onSuccess: (file) {
        notifier.setProfileImage(file);
      },
      result: result,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileViewModelProvider);

    final imageFile = profileState.profileImage;
    final isImageProcessing = profileState.isImageProcessing;

    final notifier = ref.read(profileViewModelProvider.notifier);

    return Padding(
      padding: AppPadding.xs,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: AppPadding.xs,
              child: circleButton(
                context: context,
                icon: Icons.arrow_back,
                onTap: onBackClicked
              ),
            ),
          ),

          StaggeredSlideFade(
            delay: 2 * AppMotion.staggerUnit,
            child: Text(
              tr(context, "profile_title"),
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 21,
              ),
            ),
          ),

          StaggeredSlideFade(
            delay: 3 * AppMotion.staggerUnit,
            child: Text(
              tr(context, "profile_subtitle"),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.normal),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          StaggeredSlideFade(
            delay: 4 * AppMotion.staggerUnit,
            child: Align(
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(width: 0.1, color: Colors.black45),
                ),
                child: InkWell(
                  onTap: isImageProcessing
                      ? null
                      : () {
                          MediaFlow.open(
                            allowedTypes: [
                              MediaType.camera,
                              MediaType.gallery,
                              MediaType.file,
                            ],
                            context: context,
                            ref: ref,
                            currentFile: profileState.profileImage,

                            onViewed: (file) async {
                              final editedFile = await context.push<File>(
                                RoutePaths.imagePreview,
                                extra: (
                                  file: file,
                                  name: profileState.name,
                                  isFromOthersProfile: false,
                                  setProfileImage: false,
                                  showReplyBar: false,
                                  isfromCollectionScreen: false,
                                  hideOptionsList: const ImagePreviewOptions(
                                    showSetAsProfilePicture: false,
                                    showReport: false,
                                    showExtractContents: false,
                                  ),
                                ),
                              );

                              if (!context.mounted) return;

                              if (editedFile == null) {
                                notifier.setProfileImage(null);
                              } else {
                                handleEditedFile(
                                  context: context,
                                  editedFile: editedFile,
                                  notifier: notifier,
                                );
                              }
                            },

                            onRemove: () {
                              AppSoundService.play(AppSound.delete);
                              notifier.setProfileImage(null);
                            },

                            onPicked: (file) async {
                              final result = await notifier.handlePickedFile(
                                file,
                              );

                              if (!context.mounted) return;

                              if (result.status != MediaStatus.success ||
                                  result.file == null) {
                                handleMediaResult(
                                  context: context,
                                  onSuccess: (_) {},
                                  result: result,
                                );
                                return;
                              }

                              // ✅ Validation passed → open preview
                              final previewFile = await context.push<File>(
                                RoutePaths.imagePreview,
                                extra: (
                                  file: result.file,
                                  name: profileState.name,
                                  isFromOthersProfile: false,
                                  setProfileImage: true,
                                  showReplyBar: false,
                                  isfromCollectionScreen: false,
                                  hideOptionsList: const ImagePreviewOptions(
                                    showSetAsProfilePicture: false,
                                    showReport: false,
                                    showDelete: false,
                                    showExtractContents: false,
                                    showSearchInWeb: false,
                                    showViewInGallery: false,
                                    showSaveToCollection: false,
                                  ),
                                ),
                              );
                              if (!context.mounted) return;
                              if (previewFile == null) return;
                              notifier.setProfileImage(previewFile);
                            },

                            // ===================================================
                            // ERROR
                            // ===================================================
                            onPickedError: () {
                              const result = MediaResult(
                                status: MediaStatus.error,
                                errorKey: "image_not_selected",
                              );

                              handleMediaResult(
                                context: context,
                                onSuccess: (file) {},
                                result: result,
                              );
                            },
                          );
                        },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,

                  child: isImageProcessing
                      ? const SizedBox(
                          width: 125,
                          height: 125,
                          child: Center(
                            child: SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                color: AppColors.selection,
                              ),
                            ),
                          ),
                        )
                      : ProfileAvatar(imageFile: imageFile),
                ),
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          StaggeredSlideFade(
            delay: 5 * AppMotion.staggerUnit,
            child: Text(
              tr(context, "add_photo_title"),
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.info,
              ),
            ),
          ),

          StaggeredSlideFade(
            delay: 6 * AppMotion.staggerUnit,
            child: Text(
              'JPG, PNG... up to 2MB',
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
