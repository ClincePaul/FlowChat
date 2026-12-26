import 'package:flowchat/core/models/menu/app_menu_items.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flutter/material.dart';

class DrawerlItemMapper {
  static AppMenuItem map(BuildContext context, DrawerAction action) {
    switch (action) {
      case DrawerAction.info:
        return AppMenuItem(
          id: 'info',
          title: tr(context, 'menu_info'),
          icon: Icons.info_outline,
        );

      case DrawerAction.share:
        return AppMenuItem(
          id: 'share',
          title: tr(context, 'menu_share'),
          icon: Icons.share_outlined,
        );

      case DrawerAction.copy:
        return AppMenuItem(
          id: 'copy',
          title: tr(context, 'menu_copy'),
          icon: Icons.copy_all,
        );

      case DrawerAction.viewingallery:
        return AppMenuItem(
          id: 'viewingallery',
          title: tr(context, 'menu_viewingallery'),
          icon: Icons.photo_library,
        );

      case DrawerAction.setAsWallpaper:
        return AppMenuItem(
          id: 'setAsWallpaper',
          title: tr(context, 'menu_setaswallpaper'),
          icon: Icons.wallpaper,
        );

      case DrawerAction.setAsProfilePicture:
        return AppMenuItem(
          id: 'setAsProfilePicture',
          title: tr(context, 'menu_setasprofilepicture'),
          icon: Icons.account_circle,
        );

      case DrawerAction.saveToCollection:
        return AppMenuItem(
          id: 'savetocollection',
          title: tr(context, 'menu_savetocollection'),
          icon: Icons.bookmark_border,
        );

      case DrawerAction.extractContents:
        return AppMenuItem(
          id: 'extractContents',
          title: tr(context, 'menu_extractcontents'),
          icon: Icons.document_scanner,
        );

      case DrawerAction.searchInWeb:
        return AppMenuItem(
          id: 'searchInWeb',
          title: tr(context, 'menu_searchinweb'),
          icon: Icons.language_outlined,
        );

      case DrawerAction.delete:
        return AppMenuItem(
          id: 'delete',
          title: tr(context, 'delete'),
          icon: Icons.delete,
        );

      case DrawerAction.report:
        return AppMenuItem(
          id: 'report',
          title: tr(context, 'menu_report'),
          icon: Icons.forum,
        );

      case DrawerAction.select:
        return AppMenuItem(
          id: 'select',
          title: tr(context, 'menu_select'),
          icon: Icons.select_all,
        );

      case DrawerAction.unselectAll:
        return AppMenuItem(
          id: 'unselectAll',
          title: tr(context, 'menu_unselectall'),
          icon: Icons.deselect,
        );

      case DrawerAction.tutorial:
        return AppMenuItem(
          id: 'tutorial',
          title: tr(context, 'tutorial'),
          icon: Icons.menu_book_outlined,
        );

      case DrawerAction.restore:
        return AppMenuItem(
          id: 'restore',
          title: tr(context, 'restore_original'),
          icon: Icons.settings_backup_restore_rounded,
        );

      case DrawerAction.saveAs:
        return AppMenuItem(
          id: 'saveas',
          title: tr(context, 'saveas'),
          icon: Icons.file_copy_outlined,
        );

      case DrawerAction.compressor:
        return AppMenuItem(
          id: 'compress',
          title: tr(context, 'compressor'),
          icon: Icons.tune_outlined,
        );

      case DrawerAction.converter:
        return AppMenuItem(
          id: 'converter',
          title: tr(context, 'converter'),
          icon: Icons.sync,
        );

      case DrawerAction.openWith:
        return AppMenuItem(
          id: 'openwith',
          title: tr(context, 'openwith'),
          icon: Icons.open_in_new,
        );
    }
  }
}
