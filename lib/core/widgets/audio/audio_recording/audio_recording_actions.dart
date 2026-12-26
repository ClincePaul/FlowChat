import 'package:flowchat/core/utils/tr.dart';
import 'package:flutter/material.dart';

class AudioRecordingActions extends StatelessWidget {
  const AudioRecordingActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          tr(context, 'tapTrashToCancel'),
          overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.normal),
        ),

        Text(
           tr(context, 'tapArrowToSend'),
           overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.normal),
        ),
      ],
    );
  }
}
