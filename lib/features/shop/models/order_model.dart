import 'cart_model.dart';

class Order {
  final String id;
  final List<CartItemModel> products;
  final DateTime orderDate;
  final DateTime shippingDate;

  Order({
    required this.id,
    required this.products,
    required this.orderDate,
    required this.shippingDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'products': products.map((item) => item.toJson()).toList(),
      'orderDate': orderDate.toIso8601String(),
      'shippingDate': shippingDate.toIso8601String(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      products: (json['products'] as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      orderDate: DateTime.parse(json['orderDate']),
      shippingDate: DateTime.parse(json['shippingDate']),
    );
  }
}