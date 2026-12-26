
import 'package:flowchat/features/media/shared/document_info/doc_information/doc_file_summary.dart';
import 'package:flowchat/features/media/shared/document_info/model/doc_info_state.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_card.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_title.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class DocumentInfoBody extends StatelessWidget {
  final bool loading;
  final bool hasError;
  final DocumentInfoData? documentInfo;
  final Color buttonColor;
  final Color iconColor;

  const DocumentInfoBody({
    super.key,
    required this.loading,
    required this.hasError,
    required this.documentInfo,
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

    if (hasError || documentInfo == null) {
      return EmptyState(
        errorimage: AppAssets.errorState,
        title: tr(context, 'document_info_error_title'),
        description: tr(context, 'document_info_error_message'),
        titleFontSize: 13.5,
        descriptionFontSize: 11.5,
      );
    }

    final info = documentInfo!;

    return SingleChildScrollView(
      padding: AppPadding.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          docbuildFileSummary(
            context: context,
            info: info,
            buttonColor: buttonColor,
            iconColor: iconColor
          ),

          const SizedBox(height: AppSpacing.mdPlus),

          buildSectionTitle(
            context,
            tr(context, 'document_info_file_details'),
          ),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.insert_drive_file_outlined,
                title: tr(context, 'document_info_file_type'),
                value: info.fileType,
                iconColor: iconColor,
              ),

              _buildDivider(context),


              sectionContent(
                context,
                icon: Icons.extension_outlined,
                title: tr(context, 'document_info_extension'),
                value: info.extension,
                iconColor: iconColor,
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.data_object_outlined,
                title: tr(context, 'document_info_mime_type'),
                value: info.mimeType,
                iconColor: iconColor,
              ),

             
            ],
          ),

          const SizedBox(height: AppSpacing.mdPlus),

          buildSectionTitle(
            context,
            tr(context, 'document_info_dates'),
          ),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.edit_calendar_outlined,
                title: tr(context, 'document_info_modified'),
                value: info.modifiedDate,
                iconColor: iconColor,
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.access_time_outlined,
                title: tr(context, 'document_info_last_accessed'),
                value: info.lastAccessedDate,
                iconColor: iconColor,
              ),
            ],
          ),   
         
        ],
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      height: 0.5,
      indent: 43,
      thickness: 0.8,
      color: AppThemeColors.appWarningDialogueDividerColor(context),
    );
  }
}
