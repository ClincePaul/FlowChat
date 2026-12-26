  import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';

Widget buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: AppPadding.horizontalxxs,
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }