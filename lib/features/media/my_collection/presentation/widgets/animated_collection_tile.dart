import 'package:flutter/material.dart';

class AnimatedCollectionTile extends StatefulWidget {
  final int index;
  final Widget child;

  const AnimatedCollectionTile({
    super.key, 
    required this.index,
    required this.child,
  });

  @override
  State<AnimatedCollectionTile> createState() => AnimatedCollectionTileState();
}

class AnimatedCollectionTileState
    extends State<AnimatedCollectionTile>
    with SingleTickerProviderStateMixin {
  
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );

    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    final delay = Duration(milliseconds: widget.index.clamp(0, 11) * 25);

    Future.delayed(delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}
