// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
// import '../../../features/shop/controllers/installment_tracking_controller.dart';
// import '../../../features/shop/models/bank_account_modell.dart';
// import '../../../features/shop/models/installment_tracking_model.dart';
//
// class InstallmentService extends GetxService {
//   void listenToBankAccountChanges(String accountId) {
//     FirebaseFirestore.instance.collection('UserBanckAccount').doc(accountId).snapshots().listen((docSnapshot) {
//       if (docSnapshot.exists) {
//         final updatedAccount = UserBankAccountModel.fromDocument(docSnapshot);
//         _updateInstallmentProgress(updatedAccount);
//       }
//     });
//   }
//
//   Future<void> _updateInstallmentProgress(UserBankAccountModel updatedAccount) async {
//     final installmentSnapshot = await FirebaseFirestore.instance.collection('installmentTracking')
//         .where('userId', isEqualTo: updatedAccount.userId)
//         .where('status', isEqualTo: 'In Progress')
//         .get();
//
//     for (var doc in installmentSnapshot.docs) {
//       final installment = InstallmentTrackingModel.fromJson(doc.id, doc.data());
//
//       // Deduct installment amount logic
//       if (updatedAccount.amount >= installment.installmentAmount && installment.currentPayment < installment.totalPayments) {
//         final newCurrentPayment = installment.currentPayment + 1;
//         Map<String, dynamic> updatedData = {
//           'currentPayment': newCurrentPayment,
//           'status': newCurrentPayment == installment.totalPayments ? 'Completed' : 'In Progress'
//         };
//
//         // Update Installment Tracking Document
//         await FirebaseFirestore.instance.collection('installmentTracking')
//             .doc(installment.id)
//             .update(updatedData);
//
//         // Update InstallmentTrackingScreen
//         Get.find<InstallmentTrackingController>().updateTrackingScreen();
//       }
//     }
//   }
// }