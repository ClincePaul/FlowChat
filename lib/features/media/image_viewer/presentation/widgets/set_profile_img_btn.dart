import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget setProfileImgBtn({
  required BuildContext context,
  required VoidCallback onCancelPressed,
  required VoidCallback onDoneClicked,
}) {
  final theme = Theme.of(context);
  return Padding(
    padding: const EdgeInsets.only(
      left: AppSpacing.s,
      right: AppSpacing.s,
      bottom: AppSpacing.sm,
    ),
    child: Row(
      children: [
        Expanded(
          child: PrimaryButton(
            text: tr(context,'cancel'),
            onPressed: () {
              onCancelPressed();
            },
            backgroundColor: Colors.transparent,
            textStyle: theme.textTheme.bodyMedium?.copyWith(
              height: 1.4,
              fontWeight: FontWeight.normal,
            ),
            borderColor: AppThemeColors.borderColor(context),
            height: 40,
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        Expanded(
          child: PrimaryButton(
            text:tr(context,'done'),
            onPressed: () {
              onDoneClicked();
            },
            height: 40,
           
          ),
        ),
      ],
    ),
  );
}
