import 'package:flutter/material.dart';

class UserModel {
  String name;
  String email;
  String profileImage;
  int totalOrders;
  int savedItems;

  UserModel({
    required this.name,
    required this.email,
    required this.profileImage,
    this.totalOrders = 0,
    this.savedItems = 0,
  });
}

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  UserModel? _currentUser;

  bool get isLoggedIn => _isLoggedIn;
  UserModel? get currentUser => _currentUser;

  void login(String email, String password) {
    // Mock login logic
    _isLoggedIn = true;
    _currentUser = UserModel(
      name: 'Safrith Ahamed',
      email: email,
      profileImage: 'assets/images/profile image/WhatsApp Image 2026-04-19 at 10.55.58 AM.jpeg',
      totalOrders: 12,
      savedItems: 8,
    );
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }

  void updateProfile({String? name, String? profileImage}) {
    if (_currentUser != null) {
      if (name != null) _currentUser!.name = name;
      if (profileImage != null) _currentUser!.profileImage = profileImage;
      notifyListeners();
    }
  }

  void updateStats({int? newOrders, int? newSaved}) {
    if (_currentUser != null) {
      if (newOrders != null) _currentUser!.totalOrders = newOrders;
      if (newSaved != null) _currentUser!.savedItems = newSaved;
      notifyListeners();
    }
  }
}
