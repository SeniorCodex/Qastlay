import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get.dart';

class ProductModel {
  final int id;
  final String name;
  final String image;
  final String description;
  final double price;
  final String brand;
  final int categoryId;
  int quantity;
  bool isBestSelling;
  RxBool hideHeart;

  // Constructor
  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.brand,
    required this.categoryId,
    this.quantity = 1,
    this.isBestSelling = false,
    bool hideHeart = false,
  }) : hideHeart = RxBool(hideHeart);

  // Factory constructor for creating a ProductModel from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] is double ? json['price'] : double.tryParse(json['price'].toString()) ?? 0.0,
      brand: json['brand'] ?? '',
      categoryId: json['categoryId'] is int ? json['categoryId'] : int.tryParse(json['categoryId'].toString()) ?? 0,
      quantity: json['quantity'] ?? 1,
      hideHeart: json['hideHeart'] ?? false,
      isBestSelling: json['isBestSelling'] ?? false,
    );
  }

  // Factory constructor to create a ProductModel from Firestore document snapshot
  factory ProductModel.fromDocumentSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProductModel.fromJson(data);
  }

  // Method to convert the ProductModel to JSON/Map<String, dynamic> for Firestore
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_lowercase': name.toLowerCase(),
      'image': image,
      'description': description,
      'price': price,
      'brand': brand,
      'categoryId': categoryId,
      'quantity': quantity,
      'hideHeart': hideHeart.value,
      'isBestSelling': isBestSelling,
    };
  }
}

// Sample products list
List<ProductModel> products = [];

