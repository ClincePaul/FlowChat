import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flowchat/core/utils/tr.dart';

class WaveTextAnimation extends StatefulWidget {
  final Color? color;
  final double? fontSize;
  const WaveTextAnimation({
    super.key,
     this.color,
     this.fontSize,
    });

  @override
  State<WaveTextAnimation> createState() => _WaveTextAnimationState();
}

class _WaveTextAnimationState extends State<WaveTextAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  /// 🔧 Tunable values (UNCHANGED)
  final double amplitude = 6;
  final double frequency = 2;

  late List<String> _characters;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _characters = tr(context, 'app_name').split('');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineMedium!.copyWith(color: widget.color ?? Colors.grey.shade600 , fontSize: widget.fontSize);

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(_characters.length, (index) {
              final phaseShift = index * 0.5;

              final y = sin(
                    (t * 2 * pi * frequency) + phaseShift,
                  ) *
                  amplitude;

              return Transform.translate(
                offset: Offset(0, y),
                child: Text(
                  _characters[index],
                  style: style,
                ),
              );
            }),
          );
        },
      ),
    );
  }
}