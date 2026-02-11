import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:juicy_app/model/juices_data.dart';

class JuiceSlider extends StatelessWidget {
  final PageController pageController;
  final int currentPage;
  final ValueChanged<int> onPageChanged;
  final Function(GlobalKey) onAddToCart;

  JuiceSlider({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.onPageChanged,
    required this.onAddToCart,
  });

  final List<GlobalKey> itemKeys =
      List.generate(juices.length, (_) => GlobalKey());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return SizedBox(
      height: 600,
      width: width,
      child: AnimatedBuilder(
        animation: pageController,
        builder: (context, child) {
          return PageView.builder(
            controller: pageController,
            onPageChanged: onPageChanged,
            padEnds: false,
            itemBuilder: (context, index) {
              final actualIndex = index % juices.length;
              final imageKey = itemKeys[actualIndex];

              double value = 0.0;
              if (pageController.position.haveDimensions) {
                value = pageController.page! - index;
              }

              double t = (1 - value.abs()).clamp(0.0, 1.0);
              double smooth = Curves.easeOutCubic.transform(t);

              double scale = 0.78 + smooth * 0.50;
              double translateY = -35 * (1 - smooth);
              double blur = (1 - smooth) * 1.8;
              double opacity = smooth.clamp(0.35, 1.0);

              bool isActive = actualIndex == currentPage;

              return GestureDetector(
                onTap: () => onAddToCart(imageKey),
                child: Align(
                  alignment: Alignment.center,
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.translate(
                      offset: Offset(0, translateY + 30),
                      child: Transform.scale(
                        scale: scale,
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                AnimatedOpacity(
                                  opacity: isActive ? 1 : 0.2,
                                  duration: const Duration(milliseconds: 300),
                                  child: Container(
                                    width: width * 0.88,
                                    height: width * 0.78,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: juices[actualIndex]
                                          .color
                                          .withOpacity(0.22),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  key: imageKey,
                                  width: width * 0.88,
                                  height: 300,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(22),
                                    child: ImageFiltered(
                                      enabled: blur > 0.1,
                                      imageFilter: ImageFilter.blur(
                                        sigmaX: blur,
                                        sigmaY: blur,
                                      ),
                                      child: Image.asset(
                                        juices[actualIndex].image,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              juices[actualIndex].name,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: juices[actualIndex].color,
                              ),
                            ),
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 200),
                              opacity: isActive ? 1 : 0.0,
                              child: Text(
                                juices[actualIndex].subtitle,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
