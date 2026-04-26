import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double? originalPrice;
  final String image;
  final String badge;
  final String category;
  final String description;
  final List<String> sizes;
  final List<Color> colors;
  final double rating;
  final int reviewCount;
  final bool isFeatured;
  final bool isNewArrival;
  final bool inStock;

  const Product({
    required this.id,
    required this.name,
    this.brand = 'SHA STYLES',
    required this.price,
    this.originalPrice,
    required this.image,
    this.badge = '',
    required this.category,
    this.description = '',
    this.sizes = const ['S', 'M', 'L', 'XL'],
    this.colors = const [],
    this.rating = 4.5,
    this.reviewCount = 12,
    this.isFeatured = false,
    this.isNewArrival = false,
    this.inStock = true,
  });
}
