import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flutter/material.dart';

Widget buildFileTypeContainer({
  required BuildContext context,
  String? fileType,
  Color? fileTypeColor,
}) {
  final color = fileTypeColor ?? Colors.blue;

  return Container(
    width: 33,
    height: 41,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      boxShadow: [
        BoxShadow(
          color: color.withValues(alpha: 0.35),
          blurRadius: 4,
          offset: const Offset(2, 3),
        ),
      ],
    ),
    child: Stack(
      children: [
        // Main file shape
        ClipPath(
          clipper: FileShapeClipper(),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                 colors: [
                  Color.lerp(color, Colors.white, 0.18)!,
                  color,
                  Color.lerp(color, Colors.black, 0.45)!,
                ],
              ),
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.only(top: 5, right: 1,left: 1),
            child: fileType != null
                ? Text(
                    fileType,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                : const Icon(
                    Icons.audiotrack_rounded,
                    color: Colors.white,
                    size: AppIconSize.iconMd,
                  ),
          ),
        ),

        // Folded corner
        Positioned(
          top: 0,
          right: 0,
          child: ClipPath(
            clipper: FoldCornerClipper(),
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white, color.withValues(alpha: 0.9)],
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}


class FileShapeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const foldSize = 13.0;

    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width - foldSize, 0)
      ..lineTo(size.width, foldSize)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class FoldCornerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
