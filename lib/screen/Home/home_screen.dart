import 'package:add_to_cart_animation/add_to_cart_animation.dart';
import 'package:flutter/material.dart';
import 'package:juicy_app/model/cart_item.dart';
import 'package:juicy_app/model/juices_data.dart';
import 'package:juicy_app/screen/Home/widget/animated_juicy_header.dart';
import 'package:juicy_app/screen/Home/widget/juice_slider.dart';
import 'package:juicy_app/screen/Home/widget/price_widget.dart';
import 'package:juicy_app/screen/Home/widget/promo_card.dart';
import 'package:juicy_app/screen/Cart/cart_screen.dart';

class JuiceHomePage extends StatefulWidget {
  const JuiceHomePage({super.key});

  @override
  State<JuiceHomePage> createState() => _JuiceHomePageState();
}

class _JuiceHomePageState extends State<JuiceHomePage> {
  final PageController _pageController = PageController(
    viewportFraction: 0.55,
    initialPage: 1000,
  );

  int _currentPage = 0;

  late Function(GlobalKey) runAddToCartAnimation;
  final GlobalKey<CartIconKey> globalCartKey = GlobalKey<CartIconKey>();
  List<CartItem> cartItems = [];

  void _onChangePage(int page) {
    setState(() => _currentPage = page % juices.length);
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          1001,
          duration: const Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = juices[_currentPage].color;

    return AddToCartAnimation(
      cartKey: globalCartKey,
      width: 50,
      height: 50,
      opacity: 0.85,
      dragAnimation: const DragToCartAnimationOptions(
        duration: Duration(milliseconds: 400),
        rotation: true,
      ),
      createAddToCartAnimation: (run) => runAddToCartAnimation = run,
      child: Scaffold(
        body: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 450),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    bgColor.withOpacity(0.15),
                    Colors.white,
                  ],
                ),
              ),
            ),
            ListView(
              children: [
                SizedBox(
                  height: 720,
                  child: Stack(
                    children: [
                      AnimatedJuicyHeader(
                        cartKey: globalCartKey,
                        color: bgColor,
                        onCartTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration:
                                  const Duration(milliseconds: 550),
                              pageBuilder: (_, __, ___) =>
                                  CartPage(items: cartItems),
                              transitionsBuilder: (_, anim, __, child) {
                                return FadeTransition(
                                  opacity: CurvedAnimation(
                                      parent: anim, curve: Curves.easeOut),
                                  child: Transform.translate(
                                    offset: Offset(0, 40 * (1 - anim.value)),
                                    child: child,
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                      Positioned(
                        top: 48,
                        left: 0,
                        right: 0,
                        child: PromoCard(
                          color: bgColor,
                        ),
                      ),
                      Positioned(
                        top: 300,
                        left: 0,
                        right: 0,
                        child: JuiceSlider(
                            pageController: _pageController,
                            currentPage: _currentPage,
                            onPageChanged: _onChangePage,
                            onAddToCart: (key) {
                              runAddToCartAnimation(key);
                              cartItems.add(
                                CartItem(
                                  name: juices[_currentPage].name,
                                  image: juices[_currentPage].image,
                                  color: juices[_currentPage].color,
                                  basePrice: juices[_currentPage].price,
                                ),
                              );

                              setState(() {});
                            }),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: PriceTagFlip(
                    color: juices[_currentPage].color,
                    index: _currentPage,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
