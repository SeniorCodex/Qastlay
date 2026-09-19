import 'package:qastlay/features/shop/models/product_model.dart';
// class CartItemModel {
//   final ProductModel product;
//   int quantity;
//
//   CartItemModel({required this.product, required this.quantity});
//
//   factory CartItemModel.fromJson(Map<String, dynamic> json) {
//     return CartItemModel(
//       product: ProductModel.fromJson(json['product']),
//       quantity: json['quantity'],
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     'product': product.toJson(),
//     'quantity': quantity,
//   };
//
//   double get totalPrice => product.price * quantity;
// }


// class CartItemModel {
//   CartItemModel({required this.product, this.quantity = 1});
//   final ProductModel product;
//   int quantity;
//   double get totalPrice => product.price * product.quantity;
// }
// class Product {
//   final String name;
//
//   Product({required this.name});
// }
class CartItemModel {
  CartItemModel({required this.product, this.quantity = 1});

  final ProductModel product;
  int quantity;

  double get totalPrice => product.price * quantity;

  // Convert CartItemModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  // Create CartItemModel from JSON
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }
}
