// import 'dart:async';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../utils/exceptions/firebase_exceptions.dart';
// import '../../../utils/exceptions/format_exceptions.dart';
// import '../../../utils/exceptions/platform_exceptions.dart';
// import '../models/bank_account_modell.dart';
// import '../models/payment_merhod_model.dart';
//
// class BankAccountController extends GetxController {
//   final RxList<UserBankAccountModel> userBankAccounts = <UserBankAccountModel>[].obs;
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
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchAllUserBankAccounts();
//   }
//
//   @override
//   void onClose() {
//     _installmentTimer?.cancel();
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
//       final accounts = querySnapshot.docs.map((doc) {
//         return UserBankAccountModel.fromDocument(doc);
//       }).toList();
//       userBankAccounts.assignAll(accounts);
//     } catch (e) {
//       _handleException(e);
//     }
//   }
//
//   Future<UserBankAccountModel?> validateAccount(double installmentAmount, int totalPayments) async {
//     try {
//       await fetchAllUserBankAccounts();
//       for (var account in userBankAccounts) {
//         if (account.accountNumber == accountNumberController.text &&
//             account.password == passwordController.text) {
//
//           if (installmentAmount <= account.amount) {
//             selectedUser.value = account;
//             clearErrors();
//
//             // Start the installment process
//             _installmentTimer = Timer.periodic(Duration(seconds: 5), (timer) => _deductInstallment(account.id, installmentAmount, timer, totalPayments));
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
//       // Fetch the latest state of the account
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
//       // Deduct the installment amount from the account balance
//       final newAmount = account.amount - installmentAmount;
//       final updatedAccount = account.copyWith(amount: newAmount);
//       await _firestore.collection("UserBanckAccount").doc(account.id).update(updatedAccount.toJson());
//
//       // Update in-memory list of accounts
//       int index = userBankAccounts.indexWhere((acc) => acc.id == account.id);
//       if (index != -1) {
//         userBankAccounts[index] = updatedAccount;
//         userBankAccounts.refresh();
//         updateInstallmentTrackingScreen();
//       }
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to update account balance.', snackPosition: SnackPosition.BOTTOM);
//       timer.cancel();
//     }
//   }
//
//   void updateInstallmentTrackingScreen() {
//     userBankAccounts.refresh();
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