import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/functions/helper_function.dart';
import '../../personalization/models/address_model.dart';
import 'cart_model.dart';

class OrdersModel {
  final String id;
  final String userId;
  final OrderStatus status;
  final double totalAmount;
  final double totalPrice;
  final DateTime orderDate;
  final String paymentMethod;
  final String studentNumber;
  final AddressModel? address;
  final DateTime? deliveryDate;
  final List<CartItemModel> items;
  final int installmentPlan;

  OrdersModel({
    String? id,
    required this.userId,
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.totalPrice,
    required this.studentNumber,
    required this.orderDate,
    this.paymentMethod = 'Bankak',
    this.address,
    this.deliveryDate,
    required this.installmentPlan,
  }) : id = (id ?? generateRandomId(5)).substring(0, 5); // Ensure ID is always 5 characters

  // Formatted order date
  String get formattedOrderDate => CustomHelperFunctions.getFormattedDate(orderDate);

  // Formatted delivery date
  String get formattedDeliveryDate =>
      deliveryDate != null ? CustomHelperFunctions.getFormattedDate(deliveryDate!) : '';

  // Human-readable order status text
  String get orderStatusText {
    switch (status) {
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.shipped:
        return 'Shipment on the way';
      default:
        return 'Processing';
    }
  }

  // Convert the OrdersModel instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'status': status.name,
      'totalAmount': totalAmount,
      'totalPrice': totalPrice,
      'installmentPlan': installmentPlan,
      'orderDate': orderDate.toIso8601String(),
      'paymentMethod': paymentMethod,
      'address': address?.toJson(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
      'studentNumber': studentNumber,
    };
  }

  // Create an OrdersModel from a Firestore document snapshot
  factory OrdersModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!; // Ensure data is not null

    return OrdersModel(
      id: snapshot.id, // Document ID from Firestore
      userId: data['userId'] ?? '',
      status: data['status'] != null
          ? OrderStatus.values.firstWhere((e) => e.name == data['status'], orElse: () => OrderStatus.processing)
          : OrderStatus.processing,
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      orderDate: data['orderDate'] != null ? DateTime.parse(data['orderDate']) : DateTime.now(),
      paymentMethod: data['paymentMethod'] ?? 'Bankak',
      installmentPlan: data['installmentPlan'] ?? 0,
      address: data['address'] != null ? AddressModel.fromJson(data['address']) : null,
      deliveryDate: data['deliveryDate'] != null ? DateTime.parse(data['deliveryDate']) : null,
      items: (data['items'] as List<dynamic>).map((item) => CartItemModel.fromJson(item)).toList(),
      studentNumber: data['studentNumber'] ?? '',
    );
  }
}

// Utility function to generate a random five-character ID
String generateRandomId(int length) {
  const String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random.secure();
  return List.generate(length, (index) => chars[random.nextInt(chars.length)]).join();
}