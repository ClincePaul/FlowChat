import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';

Widget timelineStartEndDuration({
  required BuildContext context,
  required Duration effectivePosition,
  required Duration endDuration,
}) {
  return Padding(
    padding: AppPadding.horizontalxxs,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          formatDuration(effectivePosition),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.blue,
          ),
        ),
        Text(
          formatDuration(endDuration),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.normal),
        ),
      ],
    ),
  );
}
