import 'dart:io';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

class WallpaperUtils {
  WallpaperUtils._();

  static final WallpaperManagerFlutter _manager = WallpaperManagerFlutter();

  static Future<bool> setHomeScreenWallpaper(File imageFile) async {
    try {
      return await _manager.setWallpaper(
        imageFile,
        WallpaperManagerFlutter.homeScreen,
      );
    } catch (_) {
      return false;
    }
  }

  static Future<bool> setLockScreenWallpaper(File imageFile) async {
    try {
      return await _manager.setWallpaper(
        imageFile,
        WallpaperManagerFlutter.lockScreen,
      );
    } catch (_) {
      return false;
    }
  }

 static Future<bool> setBothScreenWallpaper(File imageFile) async {
  try {
    final homeSuccess = await _manager.setWallpaper(
      imageFile,
      WallpaperManagerFlutter.homeScreen,
    );

    final lockSuccess = await _manager.setWallpaper(
      imageFile,
      WallpaperManagerFlutter.lockScreen,
    );

    return homeSuccess && lockSuccess;
  } catch (_) {
    return false;
  }
}
}
