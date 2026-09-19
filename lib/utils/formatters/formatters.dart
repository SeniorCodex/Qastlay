import 'package:intl/intl.dart';

class TFormatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(
        date); // Customize the date format as needed
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(
        amount); // Customize the currency locale and symbol as ne
  }

//   static String formatPhoneNumber(String phoneNumber) {
// // Assuming a 10-digit US phone number format: (123) 456-7890
//
//     if (phoneNumber.length == 10) {
//       return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(
//           3, 6)} ${phoneNumber.substring(6)}';
//     } else if (phoneNumber.length == 11) {
//       return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(
//           4, 7)} ${phoneNumber.substring(7)}';
//     }
// // Add more custom phone number formatting logic for different formats if needed.
//     return phoneNumber;
//   }

  /// Formats a given phone number to the pattern '+XXX XX XXX XXXX'.
  static String formatPhoneNumber(String phoneNumber) {
    // Remove any non-numeric characters
    phoneNumber = phoneNumber.replaceAll(RegExp(r'\D'), '');

    if (phoneNumber.startsWith('249') && phoneNumber.length == 12) {
      return '+${phoneNumber.substring(0, 3)} ${phoneNumber.substring(3, 5)} ${phoneNumber.substring(5, 8)} ${phoneNumber.substring(8)}';
    } else if (phoneNumber.startsWith('0') && phoneNumber.length == 10) {
      return '+249 ${phoneNumber.substring(1, 3)} ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    }
    // Add more custom phone number formatting logic for different formats if needed.
    return phoneNumber;
  }
}