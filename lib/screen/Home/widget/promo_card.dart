import 'package:flutter/material.dart';
import 'package:juicy_app/screen/Home/widget/liquid_promo_clipper.dart';

class PromoCard extends StatelessWidget {
  final Color color;

  const PromoCard({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final double cardWidth = MediaQuery.of(context).size.width / 1.35;

    return Center(
      child: ClipPath(
        clipper: LiquidPromoClipper(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          width: cardWidth,
          height: 300,
          decoration: _buildDecoration(),
          child: Column(
            children: [
              const SizedBox(height: 36),
              _buildTopIcon(),
              const SizedBox(height: 16),
              _buildTitle(),
              const SizedBox(height: 2),
              _buildSubtitle(),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withOpacity(0.32),
          color,
        ],
      ),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.16),
          blurRadius: 30,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  Widget _buildTopIcon() {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.12),
            blurRadius: 20,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.local_drink_rounded,
          color: Colors.white,
          size: 10,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      "Fresh Today",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white.withOpacity(0.95),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildSubtitle() {
    return const Text(
      "Juice Sale",
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}
