import 'package:flutter/material.dart';

class JuiceModel {
  final String name;
  final String subtitle;
  final double price;
  final Color color;
  final String image;

  JuiceModel({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.color,
    required this.image,
  });
}

final List<JuiceModel> juices = [
  JuiceModel(
    name: 'Watermelon Chill',
    subtitle: 'Watermelon, lime & mint',
    price: 129,
    color: Colors.red,
    image: 'assets/watermelon_chill.png',
  ),
  JuiceModel(
    name: 'Berry Burst',
    subtitle: 'Strawberry & berries',
    price: 169,
    color: const Color(0xFFEC407A),
    image: 'assets/berry_burst.png',
  ),
  JuiceModel(
    name: 'Sunset Punch',
    subtitle: 'Orange & passionfruit',
    price: 159,
    color: const Color(0xFFFF7043),
    image: 'assets/sunset_punch.png',
  ),
  JuiceModel(
    name: 'Apple Fresh',
    subtitle: 'Apple & mint',
    price: 139,
    color: const Color(0xFFE57373),
    image: 'assets/apple_fresh.png',
  ),
  JuiceModel(
    name: 'Citrus Zing',
    subtitle: 'Orange & ginger',
    price: 159,
    color: const Color(0xFFFFA726),
    image: 'assets/citrus_zing.png',
  ),
];
