import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final double price;
  final String imgPath;
  final Color colorBox;

  CartItem({
    required this.name,
    required this.price,
    required this.imgPath,
    required this.colorBox,
  });
}

List<CartItem> cartItems = [];
