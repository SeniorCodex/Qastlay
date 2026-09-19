// import 'dart:async';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../data/repositories/authentication/repositories_authentication.dart';
// import '../../../utils/exceptions/firebase_exceptions.dart';
// import '../../../utils/exceptions/format_exceptions.dart';
// import '../../../utils/exceptions/platform_exceptions.dart';
// import '../../../utils/popups/loaders.dart';
// import '../models/bank_account_modell.dart';
// import '../models/installment_tracking_model.dart';
// import '../models/payment_merhod_model.dart';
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
//   Timer? _installmentTimer;
//   Timer? _trackingUpdateTimer;
//   StreamSubscription<DocumentSnapshot>? _accountSubscription;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchAllUserBankAccounts();
//
//     _trackingUpdateTimer = Timer.periodic(const Duration(seconds: 5), (timer) async {
//       await updateTrackingList();
//     });
//   }
//
//   @override
//   void onClose() {
//     _installmentTimer?.cancel();
//     _trackingUpdateTimer?.cancel();
//     _accountSubscription?.cancel();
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
//       // Check if the user's credentials are valid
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
//       // If the credentials are valid, check if the balance is sufficient
//       if (installmentAmount > account.amount) {
//         // Handle insufficient balance separately
//         TLoaders.errorSnackBar(
//           title: 'Error',
//           message: 'Insufficient balance to complete the transaction.',
//         );
//         return null;
//       }
//
//       // If both credentials are valid and balance is sufficient
//       selectedUser.value = account;
//       clearErrors();
//       await listenToUserBankAccount(account.id);
//       await createNewInstallmentDocument(account.id, installmentAmount, totalPayments, account);
//       _installmentTimer = Timer.periodic(const Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
//
//       return account;
//     } catch (e) {
//       // If there is any other exception
//       setGenericErrors();
//       return null;
//     }
//   }
//
//   Future<void> createNewInstallmentDocument(String accountId, double installmentAmount, int totalPayments, UserBankAccountModel account) async {
//     try {
//       final userId = AuthenticationRepository.instance.authUser?.uid;
//       final timeOfPayment = DateTime.now();
//
//       await _firestore.collection('Installments').add({
//         'totalPrice': installmentAmount * totalPayments,
//         'amount': installmentAmount,
//         'installmentAmount': installmentAmount,
//         'totalInstallmentAmount': installmentAmount,
//         'currentPayment': 0,
//         'totalPayments': totalPayments,
//         'remainingAmount': installmentAmount * totalPayments,
//         'installmentDate': timeOfPayment,
//         'status': 'Ongoing',
//         'accountId': accountId,
//         'userId': userId,
//         'name': account.name,
//         'created_at': FieldValue.serverTimestamp(),
//       });
//
//       await updateTrackingList();
//       await _updateQastlayBankAccount(account, installmentAmount, timeOfPayment);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to create new installment document.', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
//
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
//         Get.snackbar('Error', 'Insufficient balance for installment.', snackPosition: SnackPosition.BOTTOM);
//         timer.cancel();
//         return;
//       }
//
//       final newAmount = account.amount - installmentAmount;
//       final newPayment = installmentAmount * totalPayments;
//       final remainingAmount = newPayment - (installmentAmount * currentPayment);
//       final updatedAccount = account.copyWith(amount: newAmount);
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
//       await updateTrackingList();
//       await _updateQastlayBankAccount(account, installmentAmount, timeOfPayment);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
//       timer.cancel();
//     }
//   }
//
//   Future<void> updateTrackingList() async {
//     try {
//       List<InstallmentTrackingModel> trackingItems = [];
//       final querySnapshot = await _firestore.collection('Installments').orderBy('created_at', descending: true).get();
//
//       for (var doc in querySnapshot.docs) {
//         final data = doc.data();
//         final trackingItem = InstallmentTrackingModel(
//           id: doc.id,
//           orderId: data['orderId'] ?? 'N/A',
//           userId: data['userId'] ?? 'N/A',
//           installmentAmount: (data['installmentAmount']?.toDouble()) ?? 0.0,
//           installmentDate: (data['installmentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
//           totalPayments: data['totalPayments'] ?? 1,
//           currentPayment: data['currentPayment'] ?? 0,
//           status: data['status'] ?? 'Unknown',
//           totalPrice: (data['totalPrice']?.toDouble()) ?? 0.0,
//           installmentPlan: data['installmentPlan'] ?? 0,
//           remainingAmount: (data['remainingAmount']?.toDouble()) ?? 0.0,
//         );
//
//         trackingItems.add(trackingItem);
//       }
//
//       trackingList.assignAll(trackingItems);
//       trackingList.refresh();
//     } catch (e) {
//       _handleException(e);
//     }
//   }
//
//   Future<void> _updateQastlayBankAccount(UserBankAccountModel account, double installmentAmount, DateTime timeOfPayment) async {
//     try {
//       final qastlayAccountRef = _firestore.collection('QastlayBankAccount').doc(account.id);
//       final snapshot = await qastlayAccountRef.get();
//       final userId = AuthenticationRepository.instance.authUser?.uid;
//       // Check if the document exists
//       if (snapshot.exists) {
//         // Update existing document with new installment and increment totalPayment
//         await qastlayAccountRef.update({
//           'accountId': account.id,
//           'installmentAmount': installmentAmount,
//           'timeOfPayment': timeOfPayment,
//           'totalPayment': FieldValue.increment(installmentAmount),
//           'phoneNumber': account.PhoneNumber,
//           'userId': AuthenticationRepository.instance.authUser?.uid,
//           'name': account.name,
//           'created_at': FieldValue.serverTimestamp(),
//
//         });
//       } else {
//         // Create new document if it does not exist
//         await qastlayAccountRef.set({
//           'accountId': account.id,
//           'installmentAmount': installmentAmount,
//           'timeOfPayment': timeOfPayment,
//           'totalPayment': FieldValue.increment(installmentAmount),
//           'phoneNumber': account.PhoneNumber,
//           'userId': AuthenticationRepository.instance.authUser?.uid,
//           'name': account.name,
//           'created_at': FieldValue.serverTimestamp(),
//         });
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update QastlayBankAccount.', snackPosition: SnackPosition.BOTTOM);
//     }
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
// }