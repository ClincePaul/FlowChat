import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AppLoadingDialog extends StatelessWidget {
  final double? width;
  final double? height;
  const AppLoadingDialog({
    super.key,
    this.width,
    this.height
    });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Center(
          child: Lottie.asset(
            AppAssets.loading,
            width: width ?? 140,
            height: height ?? 140,
            repeat: true,
            fit: BoxFit.contain,
          ),
        ),
    );
  }
}
