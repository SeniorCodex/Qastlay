// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'dart:async';
// import '../../../data/repositories/authentication/repositories_authentication.dart';
// import '../../../utils/exceptions/firebase_exceptions.dart';
// import '../../../utils/exceptions/format_exceptions.dart';
// import '../../../utils/exceptions/platform_exceptions.dart';
// import '../../../utils/popups/loaders.dart';
// import '../models/bank_account_modell.dart';
// import '../models/installment_tracking_model.dart';
// import '../models/payment_merhod_model.dart';
// import '../../personalization/screens/notifications/AppNotification.dart';
//
// class BankAccountController extends GetxController {
//   final RxList<UserBankAccountModel> userBankAccounts = <UserBankAccountModel>[].obs;
//   final RxList<InstallmentTrackingModel> trackingList = <InstallmentTrackingModel>[].obs;
//   final Rx<UserBankAccountModel?> selectedUser = Rx<UserBankAccountModel?>(null);
//   final RxString accountNumberError = ''.obs;
//   final RxString passwordError = ''.obs;
//   final TextEditingController accountNumberController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final GlobalKey<FormState> bankAccountFormKey = GlobalKey<FormState>();
//   final RxBool hidePassword = true.obs;
//   final RxString selectedBankId = ''.obs;
//   final RxList<PaymentMethodModel> paymentMethods = <PaymentMethodModel>[].obs;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final RxDouble userTotalPayment = 0.0.obs;
//   final RxDouble totalPaymentsForAllUsers = 0.0.obs;
//
//   Timer? _installmentTimer;
//   Timer? _trackingUpdateTimer;
//   StreamSubscription<DocumentSnapshot>? _accountSubscription;
//   StreamSubscription<QuerySnapshot>? _totalPaymentsSubscription;
//   StreamSubscription<QuerySnapshot>? _userBankAccountSubscription;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchAllUserBankAccounts();
//     _trackingUpdateTimer = Timer.periodic(const Duration(seconds: 5), (timer) async {
//       await updateTrackingList();
//     });
//     listenToInstallmentsUpdates();
//     fetchUserTotalPayment();
//     _subscribeToUserBankAccountChanges();
//   }
//
//   @override
//   void onClose() {
//     _installmentTimer?.cancel();
//     _trackingUpdateTimer?.cancel();
//     _accountSubscription?.cancel();
//     _totalPaymentsSubscription?.cancel();
//     _userBankAccountSubscription?.cancel();
//     super.onClose();
//   }
//
//   void togglePasswordVisibility() {
//     hidePassword.value = !hidePassword.value;
//   }
//
//   String? validateAccountNumber(String? input) {
//     if (input == null || input.isEmpty) {
//       return 'Account number is required.';
//     }
//     return null;
//   }
//
//   String? validatePassword(String? input) {
//     if (input == null || input.isEmpty) {
//       return 'Password is required.';
//     }
//     return null;
//   }
//
//   Future<void> fetchAllUserBankAccounts() async {
//     try {
//       final querySnapshot = await _firestore.collection("UserBanckAccount").get();
//       final accounts = querySnapshot.docs.map((doc) => UserBankAccountModel.fromDocument(doc)).toList();
//       userBankAccounts.assignAll(accounts);
//     } catch (e) {
//       _handleException(e);
//     }
//   }
//
//   Future<void> listenToUserBankAccount(String accountId) async {
//     _accountSubscription = _firestore.collection('UserBanckAccount').doc(accountId).snapshots().listen(
//           (docSnapshot) {
//         if (docSnapshot.exists) {
//           final updatedAccount = UserBankAccountModel.fromDocument(docSnapshot);
//           selectedUser.value = updatedAccount;
//           int index = userBankAccounts.indexWhere((account) => account.id == updatedAccount.id);
//           if (index != -1) {
//             userBankAccounts[index] = updatedAccount;
//             userBankAccounts.refresh();
//           }
//         }
//       },
//       onError: (error) {
//         Get.snackbar('Error', 'Failed to listen to account changes.', snackPosition: SnackPosition.BOTTOM);
//       },
//     );
//   }
//
//   Future<UserBankAccountModel?> validateAccount(double installmentAmount, int totalPayments) async {
//     try {
//       await fetchAllUserBankAccounts();
//
//       UserBankAccountModel? account = userBankAccounts.firstWhereOrNull(
//             (account) => account.accountNumber == accountNumberController.text && account.password == passwordController.text,
//       );
//
//       if (account == null) {
//         setLoginErrors();
//         TLoaders.errorSnackBar(
//           title: 'Error',
//           message: 'Invalid account number or password.',
//         );
//         return null;
//       }
//
//       if (installmentAmount > account.amount) {
//         TLoaders.errorSnackBar(
//           title: 'Error',
//           message: 'Insufficient balance to complete the transaction.',
//         );
//         _sendNotificationToUser(account.id, 'Insufficient balance to complete the transaction. Please fill your bank account.');
//         return null;
//       }
//
//       selectedUser.value = account;
//       clearErrors();
//       await listenToUserBankAccount(account.id);
//       _installmentTimer = Timer.periodic(const Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
//
//       return account;
//     } catch (e) {
//       setGenericErrors();
//       return null;
//     }
//   }
//
//   // Future<void> _deductInstallment(String accountId, double installmentAmount, Timer timer, int totalPayments) async {
//   //   int currentPayment = timer.tick;
//   //   if (currentPayment > totalPayments) {
//   //     timer.cancel();
//   //     return;
//   //   }
//   //
//   //   try {
//   //     final doc = await _firestore.collection("UserBanckAccount").doc(accountId).get();
//   //     if (!doc.exists) {
//   //       Get.snackbar('Error', 'Account not found.', snackPosition: SnackPosition.BOTTOM);
//   //       timer.cancel();
//   //       return;
//   //     }
//   //
//   //     final account = UserBankAccountModel.fromDocument(doc);
//   //     if (account.amount < installmentAmount) {
//   //       Get.snackbar('Error', 'Insufficient balance for installment.', snackPosition: SnackPosition.BOTTOM);
//   //       _sendNotificationToUser(account.id, 'Insufficient balance to complete the transaction. Please fill your bank account.');
//   //       timer.cancel();
//   //       return;
//   //     }
//   //
//   //     final newAmount = account.amount - installmentAmount;
//   //     final newPayment = installmentAmount * totalPayments;
//   //     final remainingAmount = newPayment - (installmentAmount * currentPayment);
//   //     final updatedAccount = account.copyWith(amount: newAmount);
//   //     await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
//   //
//   //     int userIndex = userBankAccounts.indexWhere((acc) => acc.id == account.id);
//   //     if (userIndex != -1) {
//   //       userBankAccounts[userIndex] = updatedAccount;
//   //       userBankAccounts.refresh();
//   //     }
//   //
//   //     final timeOfPayment = DateTime.now();
//   //     await _firestore.collection('Installments').add({
//   //       'totalPrice': newPayment,
//   //       'amount': newAmount,
//   //       'installmentAmount': installmentAmount,
//   //       'currentPayment': currentPayment,
//   //       'totalPayments': totalPayments,
//   //       'remainingAmount': remainingAmount,
//   //       'installmentDate': timeOfPayment,
//   //       'status': currentPayment == totalPayments ? 'Paid' : 'Ongoing',
//   //       'accountId': accountId,
//   //       'userId': AuthenticationRepository.instance.authUser?.uid,
//   //       'name': account.name,
//   //       'created_at': FieldValue.serverTimestamp(),
//   //     });
//   //
//   //     await updateTrackingList();
//   //     await _addNewQastlayBankAccountEntry(account, installmentAmount, timeOfPayment, currentPayment);
//   //     _sendNotificationToUser(account.id, 'Installment $currentPayment paid successfully.');
//   //   } catch (e) {
//   //     Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
//   //     timer.cancel();
//   //   }
//   // }
//   Future<void> _deductInstallment(String accountId, double installmentAmount, Timer timer, int totalPayments) async {
//     int currentPayment = timer.tick;
//     if (currentPayment > totalPayments) {
//       timer.cancel();
//       return;
//     }
//
//     try {
//       final doc = await _firestore.collection("UserBanckAccount").doc(accountId).get();
//       if (!doc.exists) {
//         Get.snackbar('Error', 'Account not found.', snackPosition: SnackPosition.BOTTOM);
//         timer.cancel();
//         return;
//       }
//
//       final account = UserBankAccountModel.fromDocument(doc);
//       if (account.amount < installmentAmount) {
//         // Insufficient balance notification
//         _sendNotificationToUser(
//           account.id,
//           'Insufficient balance to complete the transaction. Please fill your bank account.',
//         );
//         timer.cancel();
//         return;
//       }
//
//       // Calculate new account amount and remaining balance for tracking
//       final newAmount = account.amount - installmentAmount;
//       final newPayment = installmentAmount * totalPayments;
//       final remainingAmount = newPayment - (installmentAmount * currentPayment);
//       final updatedAccount = account.copyWith(amount: newAmount);
//
//       // Update account balance in Firestore
//       await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
//
//       int userIndex = userBankAccounts.indexWhere((acc) => acc.id == account.id);
//       if (userIndex != -1) {
//         userBankAccounts[userIndex] = updatedAccount;
//         userBankAccounts.refresh();
//       }
//
//       final timeOfPayment = DateTime.now();
//       await _firestore.collection('Installments').add({
//         'totalPrice': newPayment,
//         'amount': newAmount,
//         'installmentAmount': installmentAmount,
//         'currentPayment': currentPayment,
//         'totalPayments': totalPayments,
//         'remainingAmount': remainingAmount,
//         'installmentDate': timeOfPayment,
//         'status': currentPayment == totalPayments ? 'Paid' : 'Ongoing',
//         'accountId': accountId,
//         'userId': AuthenticationRepository.instance.authUser?.uid,
//         'name': account.name,
//         'created_at': FieldValue.serverTimestamp(),
//       });
//
//       // Update tracking list
//       await updateTrackingList();
//       await _addNewQastlayBankAccountEntry(account, installmentAmount, timeOfPayment, currentPayment);
//
//       // Send notification based on current payment
//       if (currentPayment == 1) {
//         _sendNotificationToUser(
//           account.id,
//           'Installment $currentPayment paid successfully. Come to the office to receive to office at Khartoum, Arabe Market, Emirates Building, Office No.5.\nBring your University Card.',
//         );
//       } else if (currentPayment == totalPayments) {
//         _sendNotificationToUser(
//           account.id,
//           'Installment $currentPayment paid successfully. \nCongrats you made all payments',
//         );
//       }
//       else {
//         _sendNotificationToUser(
//           account.id,
//           'Installment $currentPayment paid successfully.',
//         );
//       }
//
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
//       timer.cancel();
//     }
//   }
//
//   Future<void> updateTrackingList() async {
//     final userId = AuthenticationRepository.instance.authUser?.uid;
//
//     if (userId == null) {
//       return;
//     }
//
//     try {
//       final querySnapshot = await _firestore
//           .collection('Installments')
//           .where('userId', isEqualTo: userId)
//           .orderBy('created_at', descending: true)
//           .get();
//
//       final trackingItems = querySnapshot.docs.map((doc) {
//         final data = doc.data();
//         return InstallmentTrackingModel(
//           id: doc.id,
//           orderId: data['orderId'] ?? '',
//           userId: data['userId'] ?? '',
//           installmentAmount: (data['installmentAmount']?.toDouble()) ?? 0.0,
//           installmentDate: (data['installmentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
//           totalPayments: data['totalPayments'] ?? 1,
//           currentPayment: data['currentPayment'] ?? 0,
//           status: data['status'] ?? 'Pending',
//           totalPrice: (data['totalPrice']?.toDouble()) ?? 0.0,
//           installmentPlan: data['installmentPlan'] ?? 0,
//           remainingAmount: (data['remainingAmount']?.toDouble()) ?? 0.0,
//         );
//       }).toList();
//
//       trackingList.assignAll(trackingItems);
//       trackingList.refresh();
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to fetch tracking data.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
//   Future<void> _addNewQastlayBankAccountEntry(UserBankAccountModel account, double installmentAmount, DateTime timeOfPayment, int currentPayment) async {
//     try {
//       final userId = AuthenticationRepository.instance.authUser?.uid;
//
//       if (userId == null) {
//         userTotalPayment.value = 0.0;
//         return;
//       }
//
//       final querySnapshot = await _firestore.collection('QastlayBankAccount').where('userId', isEqualTo: userId).get();
//
//       double userTotalPayments = installmentAmount;
//       for (var doc in querySnapshot.docs) {
//         userTotalPayments += (doc.data()['installmentAmount'] as num).toDouble();
//       }
//
//       final allPayments = await _firestore.collection('QastlayBankAccount').get();
//       double totalPayment = installmentAmount;
//       for (var doc in allPayments.docs) {
//         totalPayment += (doc.data()['installmentAmount'] as num).toDouble();
//       }
//
//       await _firestore.collection('QastlayBankAccount').add({
//         'accountId': account.id,
//         'installmentAmount': installmentAmount,
//         'timeOfPayment': timeOfPayment,
//         'totalPayment': totalPayment,
//         'phoneNumber': account.PhoneNumber,
//         'userId': userId,
//         'name': account.name,
//         'currentPayment': currentPayment,
//         'userTotalPayments': userTotalPayments,
//       });
//
//       await fetchUserTotalPayment();
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to add entry to QastlayBankAccount.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
//   Future<void> _updateQastlayBankAccountEntry(String userId) async {
//     try {
//       final querySnapshot = await _firestore.collection('QastlayBankAccount').where('userId', isEqualTo: userId).get();
//       double totalPayment = 0.0;
//       for (var doc in querySnapshot.docs) {
//         totalPayment += (doc.data()['installmentAmount'] as num).toDouble();
//       }
//
//       for (var doc in querySnapshot.docs) {
//         await _firestore.collection('QastlayBankAccount').doc(doc.id).update({'totalPayment': totalPayment});
//       }
//
//       totalPaymentsForAllUsers.value = totalPayment;
//
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update total payment for QastlayBankAccount.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
//   Future<void> fetchUserTotalPayment() async {
//     final userId = AuthenticationRepository.instance.authUser?.uid;
//
//     if (userId == null) {
//       userTotalPayment.value = 0.0;
//       return;
//     }
//
//     try {
//       final querySnapshot = await _firestore.collection('QastlayBankAccount').where('userId', isEqualTo: userId).get();
//       double totalPayment = 0.0;
//
//       for (var doc in querySnapshot.docs) {
//         totalPayment += (doc.data()['installmentAmount'] as num).toDouble();
//       }
//
//       userTotalPayment.value = totalPayment;
//
//     } catch (e) {
//       Get.snackbar('Error', 'Error fetching total payment.', snackPosition: SnackPosition.BOTTOM);
//       userTotalPayment.value = 0.0;
//     }
//   }
//
//   Future<void> _subscribeToUserBankAccountChanges() async {
//     _userBankAccountSubscription = _firestore.collection('UserBanckAccount').snapshots().listen(
//           (querySnapshot) {
//         for (var change in querySnapshot.docChanges) {
//           if (change.type == DocumentChangeType.added || change.type == DocumentChangeType.modified) {
//             final data = change.doc.data();
//             if (data != null && data.containsKey('userId')) {
//               _updateQastlayBankAccountEntry(data['userId']);
//             }
//           }
//         }
//       },
//       onError: (error) {
//         Get.snackbar('Error', 'Failed to listen to changes in UserBankAccount.', snackPosition: SnackPosition.BOTTOM);
//       },
//     );
//   }
//
//   Future<void> listenToInstallmentsUpdates() async {
//     _firestore.collection('Installments').snapshots().listen(
//           (querySnapshot) {
//         for (var change in querySnapshot.docChanges) {
//           if (change.type == DocumentChangeType.added || change.type == DocumentChangeType.modified) {
//             final data = change.doc.data();
//             if (data != null) {
//               _addNewQastlayBankAccountEntry(
//                 UserBankAccountModel(
//                   id: data['accountId'],
//                   name: data['name'],
//                   amount: data['amount'],
//                   accountNumber: '',
//                   password: '',
//                   bankId: '',
//                   PhoneNumber: data['phoneNumber'],
//                 ),
//                 data['installmentAmount'],
//                 (data['installmentDate'] as Timestamp).toDate(),
//                 data["currentPayment"] ?? 0,
//               );
//             }
//           }
//         }
//       },
//       onError: (error) {
//         Get.snackbar('Error', 'Failed to listen to installments updates.', snackPosition: SnackPosition.BOTTOM);
//       },
//     );
//   }
//
//   void clearErrors() {
//     accountNumberError.value = '';
//     passwordError.value = '';
//   }
//
//   void setLoginErrors() {
//     accountNumberError.value = 'Invalid account number or password';
//     passwordError.value = 'Invalid account number or password';
//   }
//
//   void setGenericErrors() {
//     accountNumberError.value = 'Something went wrong';
//     passwordError.value = 'Something went wrong';
//   }
//
//   void _handleException(Object e) {
//     if (e is FirebaseException) {
//       Get.snackbar('Error', TFirebaseException(e.code).message, snackPosition: SnackPosition.BOTTOM);
//     } else if (e is FormatException) {
//       Get.snackbar('Error', const TFormatException().toString(), snackPosition: SnackPosition.BOTTOM);
//     } else if (e is PlatformException) {
//       Get.snackbar('Error', TPlatformException(e.code).message, snackPosition: SnackPosition.BOTTOM);
//     } else {
//       Get.snackbar('Error', 'Something went wrong. Please try again', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
//   void printAllUsers() {
//     userBankAccounts.forEach((account) {
//       print('Account: ${account.accountNumber}, Amount: ${account.amount}');
//     });
//   }
//
//   Future<List<Map<String, dynamic>>> fetchPaymentsByUserId() async {
//     final userId = AuthenticationRepository.instance.authUser?.uid;
//
//     if (userId == null) {
//       return Future.value([]);
//     }
//
//     try {
//       final querySnapshot = await _firestore.collection('QastlayBankAccount').where('userId', isEqualTo: userId).get();
//       final payments = querySnapshot.docs.map((doc) => doc.data()).toList();
//       return payments;
//     } catch (e) {
//       Get.snackbar('Error', 'Error fetching payments data.', snackPosition: SnackPosition.BOTTOM);
//       return [];
//     }
//   }
//
//   Future<void> _sendNotificationToUser(String userId, String message) async {
//     // final querySnapshot = await _firestore
//     //     .collection('Installments')
//     //     .where('userId', isEqualTo: userId)
//     //     .orderBy('created_at', descending: true)
//     //     .get();
//     //
//     // final trackingItems = querySnapshot.docs.map((doc) {
//     try {
//       // final notification = await _firestore
//       //     .collection('notifications')
//       //     .where('userId', isEqualTo: userId)
//       //     .get();
//
//       final notification = AppNotification(
//         id: _firestore.collection('notifications').doc().id,
//         message: message,
//         timestamp: DateTime.now(),
//         userId: userId,
//       );
//       await _firestore.collection('notifications').doc(notification.id).set(notification.toJson());
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to send notification.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
// }