import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_card.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_content.dart';
import 'package:flowchat/core/widgets/app_details/app_detail_title.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/features/media/shared/audio_info/audio_information/audio_file_summary.dart';
import 'package:flowchat/features/media/shared/audio_info/model/audio_info_state.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AudioInfoBody extends StatelessWidget {
  final bool loading;
  final bool hasError;
  final AudioInfoData? audioInfo;
  final Color buttonColor;
  final Color iconColor;

  const AudioInfoBody({
    super.key,
    required this.loading,
    required this.hasError,
    required this.audioInfo,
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

    if (hasError || audioInfo == null) {
      return EmptyState(
        errorimage: AppAssets.errorState,
        title: tr(context, 'audio_info_error_title'),
        description: tr(context, 'audio_info_error_message'),
        titleFontSize: 13.5,
        descriptionFontSize: 11.5,
      );
    }

    return SingleChildScrollView(
      padding: AppPadding.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          audiobuildFileSummary(
            context: context,
            audioInfo: audioInfo!,
            buttonColor: buttonColor,
            iconColor: iconColor,
          ),

          const SizedBox(height: AppSpacing.mdPlus),

          buildSectionTitle(
            context,
            tr(context, 'audio_info_file_details'),
          ),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.data_object_outlined,
                title: tr(context, 'audio_info_format'),
                value: audioInfo!.mimeType,
                iconColor: iconColor,
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.extension_outlined,
                title: tr(context, 'audio_info_extension'),
                value: audioInfo!.extension,
                iconColor: iconColor,
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.mdPlus),

          buildSectionTitle(
            context,
            tr(context, 'audio_info_dates'),
          ),

          const SizedBox(height: AppSpacing.xs),

          buildDetailsCard(
            context,
            buttonColorValue: buttonColor,
            children: [
              sectionContent(
                context,
                icon: Icons.edit_calendar_outlined,
                title: tr(context, 'audio_info_modified'),
                value: audioInfo!.modifiedDate,
                iconColor: iconColor,
              ),

              _buildDivider(context),

              sectionContent(
                context,
                icon: Icons.access_time_outlined,
                title: tr(context, 'audio_info_last_accessed'),
                value: audioInfo!.lastAccessedDate,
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