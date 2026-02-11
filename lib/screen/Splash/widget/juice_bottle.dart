import 'package:flutter/material.dart';

class JuiceBottleWidget extends StatelessWidget {
  final double size;
  final Color? color;
  const JuiceBottleWidget({super.key, required this.size, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? const Color(0xFFFFA726);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient:
            LinearGradient(colors: [c.withOpacity(0.9), c.withOpacity(0.6)]),
        borderRadius: BorderRadius.circular(size * 0.18),
        boxShadow: [
          BoxShadow(
              color: c.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, 6))
        ],
      ),
      child: Center(
        child: Icon(Icons.local_drink,
            size: size * 0.45, color: Colors.white.withOpacity(0.95)),
      ),
    );
  }
}
