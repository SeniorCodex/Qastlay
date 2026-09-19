// import 'dart:async';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../data/repositories/authentication/repositories_authentication.dart';
// import '../../../utils/exceptions/firebase_exceptions.dart';
// import '../../../utils/exceptions/format_exceptions.dart';
// import '../../../utils/exceptions/platform_exceptions.dart';
// import '../models/bank_account_modell.dart';
// import '../models/payment_merhod_model.dart';
// import '../models/installment_tracking_model.dart';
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
//     // Start a periodic timer to update tracking list every 5 seconds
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
//   Future<void> fetchAllUserBankAccounts() async {
//     try {
//       final querySnapshot = await _firestore.collection("UserBanckAccount").get();
//       final accounts = querySnapshot.docs.map((doc) => UserBankAccountModel.fromDocument(doc)).toList();
//       userBankAccounts.assignAll(accounts);
//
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
//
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
//       for (var account in userBankAccounts) {
//         if (account.accountNumber == accountNumberController.text && account.password == passwordController.text) {
//           if (installmentAmount <= account.amount) {
//             selectedUser.value = account;
//             clearErrors();
//             await listenToUserBankAccount(account.id);
//             _installmentTimer = Timer.periodic(const Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
//             return account;
//           } else {
//             Get.snackbar('Error', 'Insufficient balance to complete the transaction.', snackPosition: SnackPosition.BOTTOM);
//             return null;
//           }
//         }
//       }
//       setLoginErrors();
//       return null;
//     } catch (e) {
//       setGenericErrors();
//       return null;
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
//       final userId = AuthenticationRepository.instance.authUser?.uid;
//       await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
//
//       int userIndex = userBankAccounts.indexWhere((acc) => acc.id == account.id);
//       if (userIndex != -1) {
//         userBankAccounts[userIndex] = updatedAccount;
//         userBankAccounts.refresh();
//       }
//
//       await _firestore.collection("Installments").doc(accountId).set({
//         'totalPrice': newPayment,
//         'amount': newAmount,
//         'installmentAmount': installmentAmount,
//         'currentPayment': currentPayment,
//         'totalPayments': totalPayments,
//         'remainingAmount': remainingAmount,
//         'installmentDate': DateTime.now(),
//         'status': 'Paid',
//         'accountId': accountId,
//         'userId':userId
//       }, SetOptions(merge: true));
//
//       updateInstallmentTrackingScreen();
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
//       timer.cancel();
//     }
//   }
//
//   Future<void> updateTrackingList() async {
//     try {
//       List<InstallmentTrackingModel> trackingItems = [];
//       final querySnapshot = await _firestore.collection('Installments').get();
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
//   void updateInstallmentTrackingScreen() {
//     trackingList.refresh();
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
//     for (var account in userBankAccounts) {
//       print('Account Number: ${account.accountNumber}, Password: ${account.password}, Amount: ${account.amount}');
//     }
//   }
//
//   String? validateAccountNumber(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Account number cannot be empty';
//     }
//     if (!GetUtils.isNumericOnly(value)) {
//       return 'Invalid account number';
//     }
//     return null;
//   }
//
//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Password cannot be empty';
//     }
//     if (value.length < 4) {
//       return 'Password must be at least 4 characters';
//     }
//     return null;
//   }
// }
//
//
//
//
//
//
//
//
// // import 'dart:async';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:get/get.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import '../../../utils/exceptions/firebase_exceptions.dart';
// // import '../../../utils/exceptions/format_exceptions.dart';
// // import '../../../utils/exceptions/platform_exceptions.dart';
// // import '../models/bank_account_modell.dart';
// // import '../models/payment_merhod_model.dart';
// // import '../models/installment_tracking_model.dart';
// //
// // class BankAccountController extends GetxController {
// //   final RxList<UserBankAccountModel> userBankAccounts = <UserBankAccountModel>[].obs;
// //   final RxList<InstallmentTrackingModel> trackingList = <InstallmentTrackingModel>[].obs;
// //   final Rx<UserBankAccountModel?> selectedUser = Rx<UserBankAccountModel?>(null);
// //   final RxString accountNumberError = ''.obs;
// //   final RxString passwordError = ''.obs;
// //   final TextEditingController accountNumberController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //   final GlobalKey<FormState> bankAccountFormKey = GlobalKey<FormState>();
// //   final RxBool hidePassword = true.obs;
// //   final RxString selectedBankId = ''.obs;
// //   final RxList<PaymentMethodModel> paymentMethods = <PaymentMethodModel>[].obs;
// //   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
// //   Timer? _installmentTimer;
// //   StreamSubscription<DocumentSnapshot>? _accountSubscription;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchAllUserBankAccounts();
// //   }
// //
// //   @override
// //   void onClose() {
// //     _installmentTimer?.cancel();
// //     _accountSubscription?.cancel();
// //     super.onClose();
// //   }
// //
// //   void togglePasswordVisibility() {
// //     hidePassword.value = !hidePassword.value;
// //   }
// //
// //   Future<void> fetchAllUserBankAccounts() async {
// //     try {
// //       final querySnapshot = await _firestore.collection("UserBanckAccount").get();
// //       final accounts = querySnapshot.docs.map((doc) {
// //         return UserBankAccountModel.fromDocument(doc);
// //       }).toList();
// //       userBankAccounts.assignAll(accounts);
// //       updateTrackingList();
// //     } catch (e) {
// //       _handleException(e);
// //     }
// //   }
// //
// //   Future<void> listenToUserBankAccount(String accountId) async {
// //     _accountSubscription = _firestore.collection('UserBanckAccount').doc(accountId).snapshots().listen(
// //           (docSnapshot) {
// //         if (docSnapshot.exists) {
// //           final updatedAccount = UserBankAccountModel.fromDocument(docSnapshot);
// //           selectedUser.value = updatedAccount;
// //
// //           // Update the userBankAccounts list with the new data
// //           int index = userBankAccounts.indexWhere((account) => account.id == updatedAccount.id);
// //           if (index != -1) {
// //             userBankAccounts[index] = updatedAccount;
// //             userBankAccounts.refresh();
// //           }
// //           updateTrackingList();
// //         }
// //       },
// //       onError: (error) {
// //         // Handle errors here if necessary
// //         Get.snackbar('Error', 'Failed to listen to account changes.', snackPosition: SnackPosition.BOTTOM);
// //       },
// //     );
// //   }
// //
// //   Future<UserBankAccountModel?> validateAccount(double installmentAmount, int totalPayments) async {
// //     try {
// //       await fetchAllUserBankAccounts();
// //       for (var account in userBankAccounts) {
// //         if (account.accountNumber == accountNumberController.text && account.password == passwordController.text) {
// //           if (installmentAmount <= account.amount) {
// //             selectedUser.value = account;
// //             clearErrors();
// //
// //             // Start listening to changes for this specific account
// //             await listenToUserBankAccount(account.id);
// //
// //             // Start the installment process
// //             _installmentTimer = Timer.periodic(const Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
// //             return account;
// //           } else {
// //             Get.snackbar('Error', 'Insufficient balance to complete the transaction.', snackPosition: SnackPosition.BOTTOM);
// //             return null;
// //           }
// //         }
// //       }
// //       setLoginErrors();
// //       return null;
// //     } catch (e) {
// //       setGenericErrors();
// //       return null;
// //     }
// //   }
// //
// //   Future<void> _deductInstallment(String accountId, double installmentAmount, Timer timer, int totalPayments) async {
// //     int currentPayment = timer.tick;
// //     if (currentPayment > totalPayments) {
// //       timer.cancel();
// //       return;
// //     }
// //
// //     try {
// //       // Fetch the latest state of the account
// //       final doc = await _firestore.collection("UserBanckAccount").doc(accountId).get();
// //       if (!doc.exists) {
// //         Get.snackbar('Error', 'Account not found.', snackPosition: SnackPosition.BOTTOM);
// //         timer.cancel();
// //         return;
// //       }
// //
// //       final account = UserBankAccountModel.fromDocument(doc);
// //       if (account.amount < installmentAmount) {
// //         Get.snackbar('Error', 'Insufficient balance for installment.', snackPosition: SnackPosition.BOTTOM);
// //         timer.cancel();
// //         return;
// //       }
// //
// //       // Deduct the installment amount from the account balance
// //       final newAmount = account.amount - installmentAmount;
// //       final updatedAccount = account.copyWith(amount: newAmount);
// //       await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
// //
// //       // Update in-memory list of accounts and tracking list
// //       int userIndex = userBankAccounts.indexWhere((acc) => acc.id == account.id);
// //       if (userIndex != -1) {
// //         userBankAccounts[userIndex] = updatedAccount;
// //         userBankAccounts.refresh();
// //       }
// //
// //       updateTrackingList();
// //       updateInstallmentTrackingScreen();
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
// //       timer.cancel();
// //     }
// //   }
// //
// //   void updateTrackingList() {
// //     // Example logic to update tracking list
// //     trackingList.assignAll(userBankAccounts.map((account) => InstallmentTrackingModel(
// //       id: 'placeholder_id', // placeholder
// //       orderId: 'placeholder_orderId', // placeholder
// //       userId: account.id,
// //       installmentAmount: 0.0, // placeholder
// //       installmentDate: DateTime.now(), // placeholder
// //       totalPayments: 1, // placeholder
// //       currentPayment: 0, // placeholder
// //       status: 'placeholder', // placeholder
// //     )));
// //     trackingList.refresh();
// //   }
// //
// //   void updateInstallmentTrackingScreen() {
// //     trackingList.refresh();
// //   }
// //
// //   void clearErrors() {
// //     accountNumberError.value = '';
// //     passwordError.value = '';
// //   }
// //
// //   void setLoginErrors() {
// //     accountNumberError.value = 'Invalid account number or password';
// //     passwordError.value = 'Invalid account number or password';
// //   }
// //
// //   void setGenericErrors() {
// //     accountNumberError.value = 'Something went wrong';
// //     passwordError.value = 'Something went wrong';
// //   }
// //
// //   void _handleException(Object e) {
// //     if (e is FirebaseException) {
// //       Get.snackbar('Error', TFirebaseException(e.code).message, snackPosition: SnackPosition.BOTTOM);
// //     } else if (e is FormatException) {
// //       Get.snackbar('Error', const TFormatException().toString(), snackPosition: SnackPosition.BOTTOM);
// //     } else if (e is PlatformException) {
// //       Get.snackbar('Error', TPlatformException(e.code).message, snackPosition: SnackPosition.BOTTOM);
// //     } else {
// //       Get.snackbar('Error', 'Something went wrong. Please try again', snackPosition: SnackPosition.BOTTOM);
// //     }
// //   }
// //
// //   void printAllUsers() {
// //     for (var account in userBankAccounts) {
// //       print('Account Number: ${account.accountNumber}, Password: ${account.password}, Amount: ${account.amount}');
// //     }
// //   }
// //
// //   String? validateAccountNumber(String? value) {
// //     if (value == null || value.isEmpty) {
// //       return 'Account number cannot be empty';
// //     }
// //     if (!GetUtils.isNumericOnly(value)) {
// //       return 'Invalid account number';
// //     }
// //     return null;
// //   }
// //
// //   String? validatePassword(String? value) {
// //     if (value == null || value.isEmpty) {
// //       return 'Password cannot be empty';
// //     }
// //     if (value.length < 4) {
// //       return 'Password must be at least 4 characters';
// //     }
// //     return null;
// //   }
// // }
// // import 'dart:async';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:get/get.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import '../../../utils/exceptions/firebase_exceptions.dart';
// // import '../../../utils/exceptions/format_exceptions.dart';
// // import '../../../utils/exceptions/platform_exceptions.dart';
// // import '../models/bank_account_modell.dart';
// // import '../models/payment_merhod_model.dart';
// //
// // class BankAccountController extends GetxController {
// //   final RxList<UserBankAccountModel> userBankAccounts = <UserBankAccountModel>[].obs;
// //   final Rx<UserBankAccountModel?> selectedUser = Rx<UserBankAccountModel?>(null);
// //   final RxString accountNumberError = ''.obs;
// //   final RxString passwordError = ''.obs;
// //   final TextEditingController accountNumberController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //   final GlobalKey<FormState> bankAccountFormKey = GlobalKey<FormState>();
// //   final RxBool hidePassword = true.obs;
// //   final RxString selectedBankId = ''.obs;
// //   final RxList<PaymentMethodModel> paymentMethods = <PaymentMethodModel>[].obs;
// //   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
// //   Timer? _installmentTimer;
// //   StreamSubscription<DocumentSnapshot>? _accountSubscription;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchAllUserBankAccounts();
// //   }
// //
// //   @override
// //   void onClose() {
// //     _installmentTimer?.cancel();
// //     _accountSubscription?.cancel();
// //     super.onClose();
// //   }
// //
// //   void togglePasswordVisibility() {
// //     hidePassword.value = !hidePassword.value;
// //   }
// //
// //   Future<void> fetchAllUserBankAccounts() async {
// //     try {
// //       final querySnapshot = await _firestore.collection("UserBanckAccount").get();
// //       final accounts = querySnapshot.docs.map((doc) {
// //         return UserBankAccountModel.fromDocument(doc);
// //       }).toList();
// //       userBankAccounts.assignAll(accounts);
// //     } catch (e) {
// //       _handleException(e);
// //     }
// //   }
// //
// //   Future<void> listenToUserBankAccount(String accountId) async {
// //     _accountSubscription = _firestore.collection('UserBanckAccount').doc(accountId).snapshots().listen(
// //           (docSnapshot) {
// //         if (docSnapshot.exists) {
// //           final updatedAccount = UserBankAccountModel.fromDocument(docSnapshot);
// //           selectedUser.value = updatedAccount;
// //
// //           // Update the userBankAccounts list with the new data
// //           int index = userBankAccounts.indexWhere((account) => account.id == updatedAccount.id);
// //           if (index != -1) {
// //             userBankAccounts[index] = updatedAccount;
// //             userBankAccounts.refresh();
// //           }
// //         }
// //       },
// //       onError: (error) {
// //         // Handle errors here if necessary
// //         Get.snackbar('Error', 'Failed to listen to account changes.', snackPosition: SnackPosition.BOTTOM);
// //       },
// //     );
// //   }
// //
// //   Future<UserBankAccountModel?> validateAccount(double installmentAmount, int totalPayments) async {
// //     try {
// //       await fetchAllUserBankAccounts();
// //       for (var account in userBankAccounts) {
// //         if (account.accountNumber == accountNumberController.text && account.password == passwordController.text) {
// //           if (installmentAmount <= account.amount) {
// //             selectedUser.value = account;
// //             clearErrors();
// //
// //             // Start listening to changes for this specific account
// //             await listenToUserBankAccount(account.id);
// //
// //             // Start the installment process
// //             _installmentTimer = Timer.periodic(const Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
// //             return account;
// //           } else {
// //             Get.snackbar('Error', 'Insufficient balance to complete the transaction.', snackPosition: SnackPosition.BOTTOM);
// //             return null;
// //           }
// //         }
// //       }
// //       setLoginErrors();
// //       return null;
// //     } catch (e) {
// //       setGenericErrors();
// //       return null;
// //     }
// //   }
// //
// //   Future<void> _deductInstallment(String accountId, double installmentAmount, Timer timer, int totalPayments) async {
// //     int currentPayment = timer.tick;
// //     if (currentPayment > totalPayments) {
// //       timer.cancel();
// //       return;
// //     }
// //
// //     try {
// //       // Fetch the latest state of the account
// //       final doc = await _firestore.collection("UserBanckAccount").doc(accountId).get();
// //       if (!doc.exists) {
// //         Get.snackbar('Error', 'Account not found.', snackPosition: SnackPosition.BOTTOM);
// //         timer.cancel();
// //         return;
// //       }
// //
// //       final account = UserBankAccountModel.fromDocument(doc);
// //       if (account.amount < installmentAmount) {
// //         Get.snackbar('Error', 'Insufficient balance for installment.', snackPosition: SnackPosition.BOTTOM);
// //         timer.cancel();
// //         return;
// //       }
// //
// //       // Deduct the installment amount from the account balance
// //       final newAmount = account.amount - installmentAmount;
// //       final updatedAccount = account.copyWith(amount: newAmount);
// //       await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
// //
// //       // Update in-memory list of accounts
// //       int index = userBankAccounts.indexWhere((acc) => acc.id == account.id);
// //       if (index != -1) {
// //         userBankAccounts[index] = updatedAccount;
// //         userBankAccounts.refresh();
// //         updateInstallmentTrackingScreen();
// //       }
// //     } catch (e) {
// //       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
// //       timer.cancel();
// //     }
// //   }
// //
// //   void updateInstallmentTrackingScreen() {
// //     userBankAccounts.refresh();
// //   }
// //
// //   void clearErrors() {
// //     accountNumberError.value = '';
// //     passwordError.value = '';
// //   }
// //
// //   void setLoginErrors() {
// //     accountNumberError.value = 'Invalid account number or password';
// //     passwordError.value = 'Invalid account number or password';
// //   }
// //
// //   void setGenericErrors() {
// //     accountNumberError.value = 'Something went wrong';
// //     passwordError.value = 'Something went wrong';
// //   }
// //
// //   void _handleException(Object e) {
// //     if (e is FirebaseException) {
// //       Get.snackbar('Error', TFirebaseException(e.code).message, snackPosition: SnackPosition.BOTTOM);
// //     } else if (e is FormatException) {
// //       Get.snackbar('Error', const TFormatException().toString(), snackPosition: SnackPosition.BOTTOM);
// //     } else if (e is PlatformException) {
// //       Get.snackbar('Error', TPlatformException(e.code).message, snackPosition: SnackPosition.BOTTOM);
// //     } else {
// //       Get.snackbar('Error', 'Something went wrong. Please try again', snackPosition: SnackPosition.BOTTOM);
// //     }
// //   }
// //
// //   void printAllUsers() {
// //     for (var account in userBankAccounts) {
// //       print('Account Number: ${account.accountNumber}, Password: ${account.password}, Amount: ${account.amount}');
// //     }
// //   }
// //
// //   String? validateAccountNumber(String? value) {
// //     if (value == null || value.isEmpty) {
// //       return 'Account number cannot be empty';
// //     }
// //     if (!GetUtils.isNumericOnly(value)) {
// //       return 'Invalid account number';
// //     }
// //     return null;
// //   }
// //
// //   String? validatePassword(String? value) {
// //     if (value == null || value.isEmpty) {
// //       return 'Password cannot be empty';
// //     }
// //     if (value.length < 4) {
// //       return 'Password must be at least 4 characters';
// //     }
// //     return null;
// //   }
// // }