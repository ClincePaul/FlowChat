// import 'package:flowchat/theme/animations/app_motion.dart';
// import 'package:flutter/material.dart';

// class StaggeredSlideLeft extends StatefulWidget {
//   final Widget child;
//   final int delay; // milliseconds

//   const StaggeredSlideLeft({
//     super.key,
//     required this.child,
//     required this.delay,
//   });

//   @override
//   State<StaggeredSlideLeft> createState() => _StaggeredSlideLeftState();
// }

// class _StaggeredSlideLeftState extends State<StaggeredSlideLeft>
//     with SingleTickerProviderStateMixin {
//   late AnimationController controller;
//   late Animation<Offset> slideAnimation;
//   late Animation<double> fadeAnimation;

//   @override
//   void initState() {
//     super.initState();

//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//     );

//     slideAnimation = Tween<Offset>(
//       begin: const Offset(-0.3, 0), // 👈 from left
//       end: Offset.zero,
//     ).animate(
//       CurvedAnimation(
//         parent: controller,
//         curve: AppMotion.enter,
//       ),
//     );

//     fadeAnimation = Tween<double>(
//       begin: 0,
//       end: 1,
//     ).animate(controller);

//     Future.delayed(Duration(milliseconds: widget.delay), () {
//       if (mounted) controller.forward();
//     });
//   }

//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FadeTransition(
//       opacity: fadeAnimation,
//       child: SlideTransition(
//         position: slideAnimation,
//         child: widget.child,
//       ),
//     );
//   }
// }


import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flutter/material.dart';

class StaggeredSlideLeft extends StatefulWidget {
  final Widget child;
  final int delay;
  final bool isFromRight;

  const StaggeredSlideLeft({
    super.key,
    required this.child,
    required this.delay,
    this.isFromRight = false,
  });

  @override
  State<StaggeredSlideLeft> createState() => _StaggeredSlideLeftState();
}

class _StaggeredSlideLeftState extends State<StaggeredSlideLeft>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> slideAnimation;
  late Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    slideAnimation = Tween<Offset>(
      begin: Offset(widget.isFromRight ? 0.3 : -0.3, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: AppMotion.enter,
      ),
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(controller);

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) controller.forward();
    });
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
      child: SlideTransition(
        position: slideAnimation,
        child: widget.child,
      ),
    );
  }
}
