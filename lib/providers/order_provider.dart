import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/cart_model.dart';
import 'dart:math';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => _orders;

  void placeOrder(List<CartItem> cartItems, String deliveryAddress) {
    if (cartItems.isEmpty) return;

    double total = 0.0;
    for (var item in cartItems) {
      total += item.product.price * item.quantity;
    }

    final newOrder = OrderModel(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(1000)}',
      items: List.from(cartItems), // Copy the items
      total: total,
      date: DateTime.now(),
      status: 'Processing',
      deliveryAddress: deliveryAddress,
    );

    _orders.insert(0, newOrder); // Add to the top of the list
    notifyListeners();
  }

  OrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }

  void cancelOrder(String id) {
    final index = _orders.indexWhere((o) => o.id == id);
    if (index >= 0 && _orders[index].status == 'Processing') {
      // Create a copy with 'Cancelled' status
      _orders[index] = OrderModel(
        id: _orders[index].id,
        items: _orders[index].items,
        total: _orders[index].total,
        date: _orders[index].date,
        status: 'Cancelled',
        deliveryAddress: _orders[index].deliveryAddress,
      );
      notifyListeners();
    }
  }
}
