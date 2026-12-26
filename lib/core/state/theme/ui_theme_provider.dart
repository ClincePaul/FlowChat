import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UiThemeNotifier extends Notifier<Color> {
  @override
  Color build() {
   return AppColors.buttonColor;
  }

  void changeColor(Color newColor) {
    state = newColor;
  }
}

final uiThemeProvider =
    NotifierProvider<UiThemeNotifier, Color>(UiThemeNotifier.new);