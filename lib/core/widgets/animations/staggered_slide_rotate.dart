import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flutter/material.dart';

class StaggeredRotateFadeScale extends StatefulWidget {
  final Widget child;
  final int delay; // milliseconds

  const StaggeredRotateFadeScale({
    super.key,
    required this.child,
    required this.delay,
  });

  @override
  State<StaggeredRotateFadeScale> createState() =>
      _StaggeredRotateFadeScaleState();
}

class _StaggeredRotateFadeScaleState extends State<StaggeredRotateFadeScale>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> rotationAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: AppMotion.ultraSlow,
    );

    final curved = CurvedAnimation(
      parent: controller,
      curve: AppMotion.enter, // keep consistency across app
    );

    rotationAnimation = Tween<double>(begin: 0.5, end: 1).animate(curved);

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) controller.forward(); // run once
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(turns: rotationAnimation, child: widget.child);
  }
}
