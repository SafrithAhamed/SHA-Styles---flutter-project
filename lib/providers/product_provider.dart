import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/app_data.dart' as data;

class ProductProvider extends ChangeNotifier {
  final List<Product> _allProducts = data.allProducts;
  
  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<Product> get allProducts => _allProducts;
  List<Product> get featuredProducts => data.featuredProducts;
  List<Product> get newArrivals => data.newArrivals;
  String get selectedCategory => _selectedCategory;

  // Get products based on current category and search query
  List<Product> get displayProducts {
    List<Product> filtered = _allProducts;

    if (_selectedCategory != 'All') {
      filtered = filtered.where((p) => p.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    return filtered;
  }

  List<Product> getProductsByCategory(String category) {
    return _allProducts.where((p) => p.category.toLowerCase() == category.toLowerCase()).toList();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Product? getProductById(String id) {
    try {
      return _allProducts.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  void searchProducts(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
