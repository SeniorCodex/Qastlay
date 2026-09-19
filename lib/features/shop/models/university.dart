import 'package:cloud_firestore/cloud_firestore.dart';

class University {
  final String id;
  final String studentNumber;

  University({
    required this.id,
    required this.studentNumber,
  });

  // Factory method to create an instance from a JSON object
  factory University.fromJson(String id, Map<String, dynamic> json) {
    return University(
      id: id,
      studentNumber: json['studentNumber'] as String? ?? '',
    );
  }

  // Method to convert an instance into a JSON-compatible map
  Map<String, dynamic> toJson() {
    return {
      'studentNumber': studentNumber,
    };
  }

  // Method to copy an instance with optional new values
  University copyWith({
    String? id,
    String? studentNumber,
  }) {
    return University(
      id: id ?? this.id,
      studentNumber: studentNumber ?? this.studentNumber,
    );
  }
}