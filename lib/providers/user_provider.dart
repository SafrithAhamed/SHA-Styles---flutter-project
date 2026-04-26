import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _name = 'Safrith Ahamed';
  String _email = 'safrith@styles.lk';
  String _profileImage = 'assets/images/profile image/WhatsApp Image 2026-04-19 at 10.55.58 AM.jpeg';
  int _totalOrders = 12;
  int _savedItems = 8;

  String get name => _name;
  String get email => _email;
  String get profileImage => _profileImage;
  int get totalOrders => _totalOrders;
  int get savedItems => _savedItems;

  void updateName(String newName) {
    _name = newName;
    notifyListeners();
  }

  void updateEmail(String newEmail) {
    _email = newEmail;
    notifyListeners();
  }

  void updateProfileImage(String newImage) {
    _profileImage = newImage;
    notifyListeners();
  }

  void incrementTotalOrders() {
    _totalOrders++;
    notifyListeners();
  }

  void updateSavedItems(int count) {
    _savedItems = count;
    notifyListeners();
  }
}
