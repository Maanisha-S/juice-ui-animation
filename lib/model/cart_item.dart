import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final String image;
  final Color color;
  double basePrice;
  int size;

  CartItem({
    required this.name,
    required this.image,
    required this.color,
    required this.basePrice,
    this.size = 2,
  });
}
