import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildDetailsCard(
  BuildContext context, {
  required List<Widget> children,
  required Color buttonColorValue,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s, vertical: 0),
    decoration: BoxDecoration(
      color: buttonColorValue,
      borderRadius: BorderRadius.circular(AppRadius.xsPlus),
    ),
    child: Column(children: children),
  );
}
