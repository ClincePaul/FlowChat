import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildEditor(BuildContext context, TextEditingController textController) {
  final theme = Theme.of(context);

  final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

  return Padding(
    padding: EdgeInsets.only(
      top: AppSpacing.xxs,
      left: AppSpacing.xxs,
      right: AppSpacing.xxs,
      bottom: keyboardHeight,
    ),
    child: Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.selection, width: 1),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      child: TextField(
        controller: textController,

        maxLines: null,
        minLines: 10,

        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        textCapitalization: TextCapitalization.sentences,

        textAlign: TextAlign.left,
        textAlignVertical: TextAlignVertical.top,

        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.normal,
          fontSize: 12.5,
          height: 1.1,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        scrollPadding: const EdgeInsets.only(bottom: 100),
      ),
    ),
  );
}
