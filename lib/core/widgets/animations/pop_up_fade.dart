
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flutter/material.dart';

class PopUpFade extends StatefulWidget {
  final Widget child;
  final int delay;
  final Duration duration;

  const PopUpFade({
    super.key,
    required this.child,
    this.delay = 0,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<PopUpFade> createState() => _PopUpFadeState();
}

class _PopUpFadeState extends State<PopUpFade>
    with SingleTickerProviderStateMixin {

  late final AnimationController controller;
  late final Animation<double> scaleAnimation;
  late final Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    scaleAnimation = Tween<double>(
      begin: 0.65,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppMotion.enter,
      ),
    );

    fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    if (widget.delay > 0) {
      await Future.delayed(Duration(milliseconds: widget.delay));
    }

    if (!mounted) return;

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: widget.child,
      ),
    );
  }
}
