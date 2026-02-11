import 'dart:ui';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juicy_app/model/cart_item.dart';
import 'package:juicy_app/screen/Cart/widget/floating_orbs_background.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> items;

  const CartPage({super.key, required this.items});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int expandedIndex = -1;
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _totalAmountBar(),
      body: FloatingOrbsBackground(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 10,
              child: SafeArea(
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: const Icon(
                    CupertinoIcons.back,
                    size: 28,
                    color: Colors.black,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 60,
                    child: AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [
                        ColorizeAnimatedText(
                          'Your Juicy Cart',
                          textStyle: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                          colors: [
                            Colors.orange,
                            Colors.deepOrange,
                            Colors.amber,
                            Colors.redAccent,
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: widget.items.isEmpty
                        ? const Center(
                            child: Text(
                              "Your cart is empty!",
                              style: TextStyle(fontSize: 20),
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            itemCount: widget.items.length,
                            itemBuilder: (_, index) {
                              return _buildCartItem(
                                widget.items[index],
                                index,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(CartItem item, int index) {
    bool expanded = expandedIndex == index;

    return AnimatedSize(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutBack,
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: InkWell(
              onTap: () {
                setState(() {
                  expandedIndex = expanded ? -1 : index;
                });
              },
              borderRadius: BorderRadius.circular(26),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  color: Colors.white.withOpacity(0.35),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: item.color.withOpacity(0.45),
                      blurRadius: 25,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          width: expanded ? 60 : 80,
                          height: expanded ? 60 : 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Image.asset(item.image),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F1A38),
                            ),
                          ),
                        ),
                        Text(
                          "₹ ${_getPrice(item.basePrice, item.size).toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F1A38),
                          ),
                        ),
                      ],
                    ),
                    if (expanded) const SizedBox(height: 16),
                    if (expanded)
                      Row(
                        children: [
                          SizedBox(
                            height: 155,
                            width: 90,
                            child: LiquidCircularProgressIndicator(
                              value: _liquidValue(item.size),
                              valueColor: AlwaysStoppedAnimation(item.color),
                              backgroundColor: Colors.white,
                              borderColor: item.color,
                              borderWidth: 3,
                              direction: Axis.vertical,
                              center: Image.asset(item.image),
                            ),
                          ),
                          const SizedBox(width: 18),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _sizeButton(item, 0, "Small"),
                              const SizedBox(height: 10),
                              _sizeButton(item, 1, "Medium"),
                              const SizedBox(height: 10),
                              _sizeButton(item, 2, "Large"),
                            ],
                          )
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sizeButton(CartItem item, int size, String label) {
    bool selected = item.size == size;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() => item.size = size);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
        decoration: BoxDecoration(
          color: selected ? item.color : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: item.color.withOpacity(0.45),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  double _liquidValue(int size) => [0.25, 0.55, 0.85][size];

  double _getPrice(double basePrice, int size) {
    if (size == 0) return basePrice * 0.25;
    if (size == 1) return basePrice * 0.5;
    return basePrice;
  }

  double get totalAmount {
    double total = 0;
    for (final item in widget.items) {
      total += _getPrice(item.basePrice, item.size);
    }
    return total;
  }

  Widget _totalAmountBar() {
    if (widget.items.isEmpty) return const SizedBox.shrink();

    final Color accentColor = totalAmount < 200
        ? Colors.green
        : totalAmount < 500
            ? Colors.orange
            : Colors.redAccent;

    return SafeArea(
      top: false,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: totalAmount),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: 78,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.55),
                      Colors.white.withOpacity(0.35),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withOpacity(0.25),
                      blurRadius: 24,
                      offset: const Offset(0, -6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Total",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black45,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Payable Amount",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black38,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    animatedAmountText(totalAmount, accentColor),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget animatedAmountText(double amount, Color accentColor) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: amount),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Text(
              "₹ ${value.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 6
                  ..color = accentColor.withOpacity(0.15),
              ),
            ),
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [
                  accentColor,
                  accentColor.withOpacity(0.7),
                ],
              ).createShader(bounds),
              child: Text(
                "₹ ${value.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
