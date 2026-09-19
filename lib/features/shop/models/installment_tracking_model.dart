import 'package:cloud_firestore/cloud_firestore.dart';

class InstallmentTrackingModel {
  final String id;
  final String orderId;
  final String userId;
  final double installmentAmount;
  final DateTime installmentDate;
  final int totalPayments;
  final int currentPayment;
  final double totalPrice;
  final int installmentPlan;
  final String status;
  final double remainingAmount;

  InstallmentTrackingModel({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.installmentAmount,
    required this.installmentDate,
    required this.totalPayments,
    required this.currentPayment,
    required this.totalPrice,
    required this.installmentPlan,
    required this.status,
    required this.remainingAmount,
  });

  factory InstallmentTrackingModel.fromJson(String id, Map<String, dynamic> json) {
    return InstallmentTrackingModel(
      id: id,
      orderId: json['orderId'] ?? '',
      userId: json['userId'] ?? '',
      installmentAmount: (json['installmentAmount'] as num?)?.toDouble() ?? 0.0,
      installmentDate: (json['installmentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      totalPayments: json['totalPayments'] ?? 0,
      currentPayment: json['currentPayment'] ?? 0,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
      installmentPlan: json['installmentPlan'] ?? 0,
      status: json['status'] ?? '',
      remainingAmount: (json['remainingAmount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  factory InstallmentTrackingModel.fromDoc(DocumentSnapshot doc) {
    return InstallmentTrackingModel.fromJson(doc.id, doc.data() as Map<String, dynamic>);
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'userId': userId,
      'installmentAmount': installmentAmount,
      'installmentDate': installmentDate,
      'totalPayments': totalPayments,
      'currentPayment': currentPayment,
      'totalPrice': totalPrice,
      'installmentPlan': installmentPlan,
      'status': status,
      'remainingAmount': remainingAmount,
    };
  }
}