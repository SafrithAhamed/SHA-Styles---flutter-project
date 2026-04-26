import 'package:flutter/material.dart';
import 'product_model.dart';

class CartItem {
  final String id; // Unique ID for the cart item (since same product can have different sizes/colors)
  final Product product;
  int quantity;
  final String? selectedSize;
  final Color? selectedColor;

  CartItem({
    required this.id,
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedColor,
  });
}
