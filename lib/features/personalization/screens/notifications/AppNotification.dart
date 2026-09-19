import 'package:cloud_firestore/cloud_firestore.dart';

class AppNotification {
  final String id;
  final String message;
  final String userId;
  final DateTime timestamp;

  AppNotification({
    required this.id,
    required this.message,
    required this.userId,
    required this.timestamp,
  });

  factory AppNotification.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppNotification(
      id: doc.id,
      message: data['message'],
      userId: data['userId'],
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(), // Corrected field name
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'userId': userId,
      'timestamp': Timestamp.fromDate(timestamp), // Convert DateTime to Timestamp
    };
  }
}
