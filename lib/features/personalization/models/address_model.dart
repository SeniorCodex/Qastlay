import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../utils/formatters/formatters.dart';

class AddressModel {
  String id;
  final String name;
  final String phoneNumber;
  final String street;
  final String city;
  final String state;
  final DateTime? dateTime;
  bool selectedAddress;

  AddressModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.street,
    required this.city,
    required this.state,
    this.dateTime,
    this.selectedAddress = true,
  });

  /// Format phone number
  String get formattedPhoneNo => TFormatter.formatPhoneNumber(phoneNumber);

  /// Empty factory for default AddressModel
  static AddressModel empty() => AddressModel(
    id: '',
    name: '',
    phoneNumber: '',
    street: '',
    city: '',
    state: '',
  );

  /// Convert to JSON for Firestore storage
  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'Name': name,
      'PhoneNumber': phoneNumber,
      'Street': street,
      'City': city,
      'State': state,
      'DateTime': dateTime?.toIso8601String() ?? DateTime.now().toIso8601String(),
      'SelectedAddress': selectedAddress,
    };
  }

  /// Factory method to create an AddressModel from a map (like JSON)
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['Id'] as String,
      name: json['Name'] as String,
      phoneNumber: json['PhoneNumber'] as String,
      street: json['Street'] as String,
      city: json['City'] as String,
      state: json['State'] as String,
      dateTime: json['DateTime'] != null ? DateTime.parse(json['DateTime']) : null,
      selectedAddress: json['SelectedAddress'] ?? true,
    );
  }

  /// Factory constructor to create an AddressModel from a Firestore DocumentSnapshot
  factory AddressModel.fromDocumentSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;

    DateTime? parseDateTime(dynamic dateTime) {
      if (dateTime is Timestamp) {
        return dateTime.toDate();
      } else if (dateTime is String) {
        try {
          return DateTime.parse(dateTime);
        } catch (e) {
          return null;
        }
      }
      return null;
    }

    return AddressModel(
      id: snapshot.id,
      name: data['Name'] ?? '',
      phoneNumber: data['PhoneNumber'] ?? '',
      street: data['Street'] ?? '',
      city: data['City'] ?? '',
      state: data['State'] ?? '',
      dateTime: parseDateTime(data['DateTime']),
      selectedAddress: data['SelectedAddress'] ?? true,
    );
  }

  /// String representation of address
  @override
  String toString() {
    return '$street, $city, $state';
  }
}