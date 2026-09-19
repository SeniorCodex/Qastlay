import 'package:cloud_firestore/cloud_firestore.dart';

import '../authentication/repositories_authentication.dart';

class BankAccountService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchPaymentsByUserId() async {
    final userId = AuthenticationRepository.instance.authUser?.uid;

    if (userId == null) {
      return Future.value([]);  // Return an empty list future when userId is null
    }

    try {
      final querySnapshot = await _firestore
          .collection('QastlayBankAccount')
          .where('userId', isEqualTo: userId)
          .get();

      final payments = querySnapshot.docs.map((doc) => doc.data()).toList();
      return payments;
    } catch (e) {
      print('Error fetching payments: $e');
      return [];  // Return an empty list on error
    }
  }
}