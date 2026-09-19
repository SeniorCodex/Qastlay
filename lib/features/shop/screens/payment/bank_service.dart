import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/bank_account_modell.dart';

class BankService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Fetch user bank account details from Firebase
  static Future<UserBankAccountModel?> fetchUserBankAccount(String bankId, String accountNumber) async {
    try {
      var userBankAccountSnapshot = await _firestore
          .collection('UserBanckAccount')
          .where('bankId', isEqualTo: bankId)
          .where('accountNumber', isEqualTo: accountNumber)
          .get();

      if (userBankAccountSnapshot.docs.isNotEmpty) {
        var userBankAccountData = userBankAccountSnapshot.docs.first;
        return UserBankAccountModel.fromDocument(userBankAccountData);
      }
    } catch (e) {
      print("Error fetching user bank account: $e");
    }
    return null;
  }
}