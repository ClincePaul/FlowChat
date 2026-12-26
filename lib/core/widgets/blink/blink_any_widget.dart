import 'package:flutter/material.dart';

class BlinkingWidget extends StatefulWidget {
  final Widget child;

  const BlinkingWidget({
    super.key,
    required this.child,
  });

  @override
  State<BlinkingWidget> createState() => _BlinkingWidgetState();
}

class _BlinkingWidgetState extends State<BlinkingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
  vsync: this,
  duration: const Duration(milliseconds: 900),
  lowerBound: 0.1,
  upperBound: 1.0,
)..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: widget.child,
    );
  }
}