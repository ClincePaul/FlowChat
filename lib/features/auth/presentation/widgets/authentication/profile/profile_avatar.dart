import 'dart:io';
import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/widgets/animations/staggered_slide_rotate.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';

class ProfileAvatar extends StatelessWidget {
  final File? imageFile;

  const ProfileAvatar({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 125,
          height: 125,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppThemeColors.profileAvatarBgColor(context),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              top: imageFile != null ? 0 : AppSpacing.sm,
            ),
            child: ClipOval(
              child: imageFile != null
                  ? Image.file(imageFile!, fit: BoxFit.cover)
                  : Image.asset(AppAssets.profile, fit: BoxFit.cover),
            ),
          ),
        ),

        Positioned(
          right: 6,
          bottom: 4,
          child: StaggeredRotateFadeScale(
            delay: 9 * AppMotion.staggerUnit,
            child: Container(
              padding: AppPadding.xs,
              decoration: const BoxDecoration(
                color: AppColors.info,
                shape: BoxShape.circle,
              ),
              child: Icon(
                imageFile == null ? Icons.add : Icons.edit,
                size: AppIconSize.iconXl,
                color: Colors.white,
              ),
            ),
          ),
        ),

        if (imageFile == null)
          Positioned(
            top: 44,
            left: 46,
            child: StaggeredRotateFadeScale(
              delay: 9* AppMotion.staggerUnit,
              child: Container(
                padding: AppPadding.s,
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: AppIconSize.iconxxl,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
