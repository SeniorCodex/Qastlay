import 'package:cloud_firestore/cloud_firestore.dart';

class UserBankAccountModel {
  final String id;
  final String PhoneNumber;
  final String accountNumber;
  final double amount;
  final String name;
  final String password;
  final String bankId;

  UserBankAccountModel({
    required this.id,
    required this.PhoneNumber,
    required this.accountNumber,
    required this.amount,
    required this.name,
    required this.password,
    required this.bankId,
  });

  factory UserBankAccountModel.fromJson(String id, Map<String, dynamic> json) {
    return UserBankAccountModel(
      id: id,
      PhoneNumber: json['PhoneNumber'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      amount: json['amount'] is double ? json['amount'] : double.tryParse(json['amount'].toString()) ?? 0.0,
      name: json['name'] ?? '',
      password: json['password'] ?? '',
      bankId: json['bankId'] ?? '',
    );
  }

  factory UserBankAccountModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserBankAccountModel.fromJson(doc.id, data);
  }

  Map<String, dynamic> toJson() {
    return {
      'PhoneNumber': PhoneNumber,
      'accountNumber': accountNumber,
      'amount': amount,
      'name': name,
      'password': password,
      'bankId': bankId,
    };
  }

  UserBankAccountModel copyWith({
    String? id,
    String? PhoneNumber,
    String? accountNumber,
    double? amount,
    String? name,
    String? password,
    String? bankId,
  }) {
    return UserBankAccountModel(
      id: id ?? this.id,
      PhoneNumber: PhoneNumber ?? this.PhoneNumber,
      accountNumber: accountNumber ?? this.accountNumber,
      amount: amount ?? this.amount,
      name: name ?? this.name,
      password: password ?? this.password,
      bankId: bankId ?? this.bankId,
    );
  }
}