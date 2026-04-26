import 'cart_model.dart';

class OrderModel {
  final String id;
  final List<CartItem> items;
  final double total;
  final DateTime date;
  final String status;
  final String deliveryAddress;

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.date,
    required this.status,
    required this.deliveryAddress,
  });
}
