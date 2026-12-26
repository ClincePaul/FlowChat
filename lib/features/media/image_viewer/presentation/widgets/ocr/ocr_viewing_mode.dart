import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildExtractedText(BuildContext context, String editedText) {
  final theme = Theme.of(context);

  return SingleChildScrollView(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    child: Align(
      alignment: Alignment.topLeft,
      child: SelectableText(
        editedText,
        textAlign: TextAlign.left,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.normal,
          fontSize: 12.5,
          height: 1.1,
        ),
      ),
    ),
  );
}
