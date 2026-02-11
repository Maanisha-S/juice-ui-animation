import 'dart:math';

import 'package:flutter/material.dart';

class FloatingOrbsBackground extends StatefulWidget {
  final Widget child;

  const FloatingOrbsBackground({super.key, required this.child});

  @override
  State<FloatingOrbsBackground> createState() => _FloatingOrbsBackgroundState();
}

class _FloatingOrbsBackgroundState extends State<FloatingOrbsBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 14))
          ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Stack(
          children: [
            Container(color: const Color(0xFFF7F7F7)),
            Positioned(
              top: 100 + sin(_controller.value * pi) * 40,
              left: 50,
              child: _orb(120, Colors.orangeAccent),
            ),
            Positioned(
              bottom: 120 + cos(_controller.value * pi) * 50,
              right: 60,
              child: _orb(160, Colors.redAccent),
            ),
            Positioned(
              top: 300 + sin(_controller.value * pi) * 30,
              right: 100,
              child: _orb(90, Colors.amber),
            ),
            widget.child,
          ],
        );
      },
    );
  }

  Widget _orb(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(0.45),
            color.withOpacity(0.05),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
