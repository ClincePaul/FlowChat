import 'package:flowchat/core/errors/app_error_types.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flutter/material.dart';
import '../errors/app_error.dart';

class ErrorPresenter {
  static void show(BuildContext context, String message, AppError error) {
    IconData icon;

    switch (error.type) {
      case AppErrorType.network:
        icon = Icons.wifi_off;
        break;

      case AppErrorType.urlLaunch:
        icon = Icons.portable_wifi_off;
        break;

      case AppErrorType.invalidUrl:
        icon = icon = Icons.link_off;
        break;

      case AppErrorType.invalidArgument:
        icon = Icons.storage_outlined;
        break;

      case AppErrorType.platformException:
        icon = Icons.phone_android_outlined;
        break;

      case AppErrorType.unknown:
        icon = Icons.help_outline;
        break;
    }
    AppSoundService.play(AppSound.notification);
    AppStatusBanner.show(
      context: context,
      message: tr(context,message),
      icon: icon,
    );
  }
}