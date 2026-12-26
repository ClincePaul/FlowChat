import 'package:flowchat/core/utils/tr.dart';
import 'package:flutter/material.dart';

class DateGroupFormatter {
  static String getDateLabel(BuildContext context, DateTime date) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final difference = today
        .difference(DateTime(date.year, date.month, date.day))
        .inDays;

    if (difference == 0) {
      return tr(context, 'today');
    }

    if (difference == 1) {
      return tr(context, 'yesterday');
    }

    return formatDate(date);
  }

  static String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
