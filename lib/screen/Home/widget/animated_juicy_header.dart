import 'package:add_to_cart_animation/add_to_cart_icon.dart';
import 'package:flutter/material.dart';

class AnimatedJuicyHeader extends StatefulWidget {
  final GlobalKey<CartIconKey> cartKey;
  final VoidCallback onCartTap;
  final Color color;

  const AnimatedJuicyHeader({
    super.key,
    required this.cartKey,
    required this.onCartTap,
    required this.color,
  });

  @override
  State<AnimatedJuicyHeader> createState() => AnimatedJuicyHeaderState();
}

class AnimatedJuicyHeaderState extends State<AnimatedJuicyHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _iconScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _iconScale = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Fresh Juices",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: widget.color,
                letterSpacing: 1.0,
              ),
            ),
            GestureDetector(
              onTap: widget.onCartTap,
              child: ScaleTransition(
                scale: _iconScale,
                child: AddToCartIcon(
                  key: widget.cartKey,
                  icon: Icon(
                    Icons.shopping_bag,
                    size: 34,
                    color: widget.color,
                  ),
                  badgeOptions: const BadgeOptions(
                    active: false,
                  ),
                ),
              ),
            ),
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
