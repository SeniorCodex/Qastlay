import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationBankAccountModel {
  final String id;
  final double amount;
  final double totalPayment;
  final String bankId;
  final DateTime lastUpdated;
  final String phone;
  final String name;

  ApplicationBankAccountModel({
    required this.id,
    required this.amount,
    required this.totalPayment,
    required this.bankId,
    required this.lastUpdated,
    required this.phone,
    required this.name,
  });

  // Factory method to create an instance from a JSON object
  factory ApplicationBankAccountModel.fromJson(String id, Map<String, dynamic> json) {
    return ApplicationBankAccountModel(
      id: id,
      amount: (json['amount'] as num).toDouble(),
      totalPayment: (json['totalPayment'] as num).toDouble(),
      bankId: json['bankId'],
      lastUpdated: (json['lastUpdated'] as Timestamp).toDate(),
      phone: json['phone'],
      name: json['name'],
    );
  }

  // Method to convert an instance into a JSON-compatible map
  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'totalPayment': totalPayment,
      'bankId': bankId,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
      'phone': phone,
      'name': name,
    };
  }

  // Method to copy an instance with optional new values
  ApplicationBankAccountModel copyWith({
    String? id,
    double? amount,
    double? totalPayment,
    String? bankId,
    DateTime? lastUpdated,
    String? phone,
    String? name,
  }) {
    return ApplicationBankAccountModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      totalPayment: totalPayment ?? this.totalPayment,
      bankId: bankId ?? this.bankId,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      phone: phone ?? this.phone,
      name: name ?? this.name,
    );
  }
}