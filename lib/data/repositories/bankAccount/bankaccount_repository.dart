import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../features/shop/models/payment_merhod_model.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';

class BankAccountRepository extends GetxController {
  static BankAccountRepository get instance => Get.find();
  //
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Fetch all banks
  Future<List<PaymentMethodModel>> fetchBanks() async {
    try {
      final querySnapshot = await _db.collection('Banks').get();
      return querySnapshot.docs.map((doc) {
        final data = doc.data();
        return PaymentMethodModel.fromFirestore(data);
      }).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Fetch bank by bank ID
  Future<List<PaymentMethodModel>> fetchBankById(String bankId) async {
    try {
      print('Querying Firestore for banks with bankId: $bankId');
      final querySnapshot = await _db
          .collection('Banks')
          .where('bankId', isEqualTo: bankId)
          .get();

      print('Query snapshot received.');
      if (querySnapshot.docs.isNotEmpty) {
        print('Found ${querySnapshot.docs.length} banks for bankId: $bankId');
        return querySnapshot.docs.map((doc) {
          final data = doc.data();
          return PaymentMethodModel.fromFirestore(data);
        }).toList();
      } else {
        print('No banks found for bankId: $bankId');
        return [];
      }
    } on FirebaseException catch (e, stackTrace) {
      print('FirebaseException: ${e.message}, Stack trace: ${stackTrace.toString()}');
      throw TFirebaseException(e.code).message;
    } on FormatException catch (e, stackTrace) {
      print('FormatException: ${e.message}, Stack trace: ${stackTrace.toString()}');
      throw const TFormatException();
    } on PlatformException catch (e, stackTrace) {
      print('PlatformException: ${e.message}, Stack trace: ${stackTrace.toString()}');
      throw TPlatformException(e.code).message;
    } catch (e, stackTrace) {
      print('Unknown exception: ${e.toString()}, Stack trace: ${stackTrace.toString()}');
      throw 'Something went wrong. Please try again';
    }
  }
}