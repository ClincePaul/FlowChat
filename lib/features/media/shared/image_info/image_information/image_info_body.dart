import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_card.dart';
import 'package:flowchat/features/media/shared/image_info/image_information/image_file_summary.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_title.dart';
import 'package:flowchat/features/media/shared/image_info/model/image_info_state.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ImageInfoBody extends StatelessWidget {
  final bool loading;
  final bool hasError;
  final ImageInfoData? imageInfo;
  final Color buttonColor;
  final Color iconColor;

  const ImageInfoBody({
    super.key,
    required this.loading,
    required this.hasError,
    required this.imageInfo,
    required this.buttonColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Center(
        child: Lottie.asset(
          AppAssets.loading,
          width: 80,
          height: 80,
          repeat: true,
          fit: BoxFit.contain,
        ),
      );
    }

    if (hasError || imageInfo == null) {
      return EmptyState(
        errorimage: AppAssets.errorState,
        title: tr(context,'image_info_error_title'), 
        description: tr(context,'image_info_error_message'),
       titleFontSize: 13.5,
        descriptionFontSize: 11.5,
        );
    }

    return SingleChildScrollView(
      padding: AppPadding.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildFileSummary(context, imageInfo, buttonColor, iconColor),

          const SizedBox(height: AppSpacing.lgPlus),

          buildSectionTitle(context, tr(context,'image_info_image_details')),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.open_in_full,
                title: tr(context,'image_info_dimensions'),
                value: '${imageInfo!.width} × ${imageInfo!.height}',
                iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.aspect_ratio_outlined,
                title: tr(context,'image_info_aspect_ratio'),
                value:
                    '${imageInfo!.aspectRatioName}  (${imageInfo!.aspectRatio})',
                    iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.screen_rotation_outlined,
                title: tr(context,'image_info_orientation'),
                value: imageInfo!.orientation,
                iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.auto_awesome,
                title:  tr(context,'image_info_total_pixels'),
                value: imageInfo!.totalPixels,
                iconColor: iconColor
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          buildSectionTitle(context, tr(context,'image_info_file_details')),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue:buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.insert_drive_file_outlined,
                title: tr(context,'image_info_file_type'),
                value: imageInfo!.fileType,
                iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.data_object_outlined,
                title: tr(context,'image_info_format'),
                value: imageInfo!.mimeType,
                iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.storage_outlined,
                title: tr(context,'image_info_file_size'),
                value: imageInfo!.fileSize,
                iconColor: iconColor
              ),
            ],
          ),

           const SizedBox(height: AppSpacing.lgPlus),

          buildSectionTitle(context, tr(context,'image_info_dates')),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.edit_calendar_outlined,
                title: tr(context,'image_info_modified'),
                value: imageInfo!.modifiedDate,
                iconColor: iconColor
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.access_time_outlined,
                title: tr(context,'image_info_last_accessed'),
                value: imageInfo!.lastAccessedDate,
                iconColor: iconColor
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildDivider(BuildContext context) {
    return  Divider(height: 0.5, indent: 43 ,thickness: 0.8,color: AppThemeColors.appWarningDialogueDividerColor(context),);
  }
}
