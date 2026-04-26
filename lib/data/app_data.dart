import 'package:flutter/material.dart';
import '../models/product_model.dart';

class AppCategory {
  final String id;
  final String name;
  final String image;
  final int productCount;

  const AppCategory({
    required this.id,
    required this.name,
    required this.image,
    this.productCount = 0,
  });
}

class AppBanner {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final String buttonText;

  const AppBanner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.buttonText,
  });
}

// ==========================================
// MOCK DATA
// ==========================================

// 1. BANNERS
final List<AppBanner> appBanners = [
  const AppBanner(
    id: 'b1',
    title: 'Autumn Collection',
    subtitle: 'Discover the new season',
    image: 'assets/images/home images/Screenshot 2026-04-23 171953.png',
    buttonText: 'Shop Now',
  ),
];

// 2. CATEGORIES
final List<AppCategory> appCategories = [
  const AppCategory(id: 'c1', name: 'Women', image: 'assets/images/home images/Screenshot 2026-04-23 171321.png', productCount: 12),
  const AppCategory(id: 'c2', name: 'Men', image: 'assets/images/home images/Screenshot 2026-04-23 171350.png', productCount: 8),
  const AppCategory(id: 'c3', name: 'Kids', image: 'assets/images/home images/Screenshot 2026-04-23 171439.png', productCount: 5),
];

// 3. PRODUCTS (All 25 products collected from screens)
final List<Product> allProducts = [
  // --- HOME SCREEN (Featured) ---
  const Product(
    id: 'p1',
    name: 'Tailored Wool Coat',
    price: 4500,
    image: 'assets/images/home images/Screenshot 2026-04-23 172229.png',
    category: 'Women',
    description: 'Heritage Camel',
    isFeatured: true,
  ),
  const Product(
    id: 'p2',
    name: 'Dusk Gradient Frames',
    price: 2500,
    image: 'assets/images/home images/Screenshot 2026-04-23 172353.png',
    category: 'Accessories',
    description: 'Onyx & Gold',
    isFeatured: true,
  ),
  const Product(
    id: 'p3',
    name: 'Avenue Satchel',
    price: 8900,
    image: 'assets/images/home images/Screenshot 2026-04-23 172514.png',
    category: 'Bags',
    description: 'Espresso Grain',
    isFeatured: true,
  ),
  const Product(
    id: 'p4',
    name: 'Knit Ensemble',
    price: 3400,
    image: 'assets/images/home images/Screenshot 2026-04-23 172629.png',
    category: 'Women',
    description: 'Ivory Cashmere',
    isFeatured: true,
  ),

  // --- PRODUCT LISTING SCREEN (Curated/All) ---
  const Product(
    id: 'p5',
    name: 'Heritage Silk Wrap',
    price: 4250,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120636.png',
    category: 'Women',
    description: "AUTUMN SPRING '24",
  ),
  const Product(
    id: 'p6',
    name: 'Pleated Midi Column',
    price: 2900,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120721.png',
    category: 'Women',
    description: 'ESSENTIAL HERITAGE',
  ),
  const Product(
    id: 'p7',
    name: 'Gold-Link Shoulder Bag',
    price: 5400,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120754.png',
    category: 'Bags',
    description: 'LIMITED EDITION',
    isNewArrival: true,
    badge: 'NEW',
  ),
  const Product(
    id: 'p8',
    name: 'Structured Wool Coat',
    price: 8300,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120836.png',
    category: 'Women',
    description: 'WINTER COLLECTION',
  ),
  const Product(
    id: 'p9',
    name: 'Ochre Flow Maxi',
    price: 3600,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120905.png',
    category: 'Women',
    description: 'RESORT WEAR',
  ),
  const Product(
    id: 'p10',
    name: 'Terracotta Heel',
    price: 1800,
    image: 'assets/images/all category screen/Screenshot 2026-04-26 120941.png',
    category: 'Shoes',
    description: 'FOOTWEAR COLLECTION',
  ),

  // --- MEN CATEGORY ---
  const Product(
    id: 'p11',
    name: 'Grand Atelier\nCharcoal Blazer',
    price: 8500,
    image: 'assets/images/men images/Screenshot 2026-04-26 095655.png',
    category: 'Men',
    description: 'Italian wool with 24k gold\nhardware accents. HERITAGE COLLECTION',
  ),
  const Product(
    id: 'p12',
    name: 'Architect Poplin Shirt',
    price: 1800,
    image: 'assets/images/men images/Screenshot 2026-04-26 095752.png',
    category: 'Men',
    colors: [Color(0xffffffff), Color(0xff1b1d0e)],
  ),
  const Product(
    id: 'p13',
    name: 'Empire Wool Trousers',
    price: 2400,
    image: 'assets/images/men images/Screenshot 2026-04-26 095954.png',
    category: 'Men',
  ),
  const Product(
    id: 'p14',
    name: 'Silk Road Resort\nShirt',
    price: 3250,
    image: 'assets/images/men images/Screenshot 2026-04-26 100100.png',
    category: 'Men',
    description: 'Pure Mulberry silk in Golden\nSand.',
  ),

  // --- WOMEN CATEGORY ---
  const Product(
    id: 'p15',
    name: 'Aurelia Silk Wrap',
    price: 4500,
    image: 'assets/images/women images/Screenshot 2026-04-25 165223.png',
    category: 'Women',
  ),
  const Product(
    id: 'p16',
    name: 'Sculpted Flora Hoops',
    price: 1250,
    image: 'assets/images/women images/Screenshot 2026-04-25 165441.png',
    category: 'Women',
  ),
  const Product(
    id: 'p17',
    name: 'Terra Cotta Trousers',
    price: 3800,
    image: 'assets/images/women images/Screenshot 2026-04-25 165552.png',
    category: 'Women',
  ),
  const Product(
    id: 'p18',
    name: 'The Atelier Blazer',
    price: 6200,
    image: 'assets/images/women images/Screenshot 2026-04-25 165703.png',
    category: 'Women',
  ),
  const Product(
    id: 'p19',
    name: 'Desert Rose Sundress',
    price: 3450,
    image: 'assets/images/women images/Screenshot 2026-04-25 165815.png',
    category: 'Women',
  ),
  const Product(
    id: 'p20',
    name: 'Riviera Woven Tote',
    price: 1850,
    image: 'assets/images/women images/Screenshot 2026-04-25 165924.png',
    category: 'Bags',
  ),

  // --- KIDS CATEGORY ---
  const Product(
    id: 'p21',
    name: 'IVORY LACE GOWN',
    price: 1820,
    image: 'assets/images/kids images/Screenshot 2026-04-26 102757.png',
    category: 'Kids',
  ),
  const Product(
    id: 'p22',
    name: 'REGENCY WAISTCOAT\nSET',
    price: 1500,
    image: 'assets/images/kids images/Screenshot 2026-04-26 102958.png',
    category: 'Kids',
  ),
  const Product(
    id: 'p23',
    name: 'OATMEAL CASHMERE\nROMPER',
    price: 980,
    image: 'assets/images/kids images/Screenshot 2026-04-26 103033.png',
    category: 'Kids',
  ),
  const Product(
    id: 'p24',
    name: 'FLORA SILK DAY DRESS',
    price: 2200,
    image: 'assets/images/kids images/Screenshot 2026-04-26 103144.png',
    category: 'Kids',
  ),
  const Product(
    id: 'p25',
    name: 'MINI HERITAGE\nSHERWANI',
    price: 2850,
    image: 'assets/images/kids images/Screenshot 2026-04-26 103208.png',
    category: 'Kids',
  ),
];

// ==========================================
// HELPER LISTS & FUNCTIONS
// ==========================================

// 1. Filtered Lists
List<Product> get featuredProducts => allProducts.where((p) => p.isFeatured).toList();
List<Product> get newArrivals => allProducts.where((p) => p.isNewArrival).toList();

// 2. Helper Functions
List<Product> getProductsByCategory(String category) {
  return allProducts.where((p) => p.category.toLowerCase() == category.toLowerCase()).toList();
}

Product? getProductById(String id) {
  try {
    return allProducts.firstWhere((p) => p.id == id);
  } catch (e) {
    return null;
  }
}
