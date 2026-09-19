// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class TransactionModel {
//   final String id;
//   final String userId;
//   final double amount;
//   final DateTime date;
//   final String description;
//
//   TransactionModel({
//     required this.id,
//     required this.userId,
//     required this.amount,
//     required this.date,
//     required this.description,
//   });
//
//   factory TransactionModel.fromJson(String id, Map<String, dynamic> json) {
//     return TransactionModel(
//       id: id,
//       userId: json['userId'],
//       amount: json['amount'],
//       date: (json['date'] as Timestamp).toDate(),
//       description: json['description'],
//     );
//   }
//
//   factory TransactionModel.fromDocument(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return TransactionModel.fromJson(doc.id, data);
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'userId': userId,
//       'amount': amount,
//       'date': Timestamp.fromDate(date),
//       'description': description,
//     };
//   }
// }