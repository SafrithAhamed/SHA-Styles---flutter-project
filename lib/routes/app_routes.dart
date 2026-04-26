import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/categories/women_category_screen.dart';
import '../screens/categories/men_category_screen.dart';
import '../screens/categories/kids_category_screen.dart';
import '../screens/products/product_listing_screen.dart';
import '../screens/products/product_detail_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/checkout/checkout_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/order_history_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String womenCategory = '/category/women';
  static const String menCategory = '/category/men';
  static const String kidsCategory = '/category/kids';
  static const String productListing = '/products';
  static const String productDetail = '/product/detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String orderHistory = '/order-history';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        login: (context) => const LoginScreen(),
        register: (context) => const RegisterScreen(),
        home: (context) => const HomeScreen(),
        womenCategory: (context) => const WomenCategoryScreen(),
        menCategory: (context) => const MenCategoryScreen(),
        kidsCategory: (context) => const KidsCategoryScreen(),
        productListing: (context) => const ProductListingScreen(),
        productDetail: (context) => const ProductDetailScreen(),
        cart: (context) => const CartScreen(),
        checkout: (context) => const CheckoutScreen(),
        profile: (context) => const ProfileScreen(),
        editProfile: (context) => const EditProfileScreen(),
        orderHistory: (context) => const OrderHistoryScreen(),
      };
}
