import 'package:flutter/material.dart';
import 'package:juicy_app/model/juices_data.dart';

class PriceTagFlip extends StatefulWidget {
  final Color color;
  final int index;

  const PriceTagFlip({
    super.key,
    required this.color,
    required this.index,
  });

  @override
  State<PriceTagFlip> createState() => _PriceTagFlipState();
}

class _PriceTagFlipState extends State<PriceTagFlip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _flip;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _flip = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    Future.delayed(Duration.zero, () => _controller.forward());
  }

  @override
  void didUpdateWidget(covariant PriceTagFlip oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.index != widget.index) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final price = juices[widget.index].price;

    return AnimatedBuilder(
      animation: _flip,
      builder: (context, child) {
        final angle = _flip.value * 3.14;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(angle),
          child: Container(
            height: 55,
            width: 180,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: angle < 1.57 ? Colors.white : widget.color,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: widget.color, width: 2),
            ),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationX(angle > 1.57 ? 3.14 : 0),
              child: Text(
                "₹$price EACH",
                style: TextStyle(
                  color: angle < 1.57 ? widget.color : Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
