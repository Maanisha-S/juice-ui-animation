import 'package:flutter/material.dart';

class LiquidPromoClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height * 0.75);

    path.cubicTo(
      size.width * 0.15,
      size.height,
      size.width * 0.35,
      size.height * 0.6,
      size.width * 0.5,
      size.height * 0.75,
    );

    path.cubicTo(
      size.width * 0.7,
      size.height * 0.95,
      size.width * 0.85,
      size.height * 0.65,
      size.width,
      size.height * 0.75,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
