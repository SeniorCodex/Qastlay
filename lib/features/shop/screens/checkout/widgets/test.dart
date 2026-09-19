//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import '../../../../utils/constants/colors.dart';
// import '../../../../utils/constants/sizes.dart';
// import '../../../../utils/functions/helper_function.dart';
// import '../../controllers/bank_account_controller.dart';
// import '../../controllers/checkout_controller.dart';
// import '../../controllers/order_controller.dart';
// import '../../models/bank_account_modell.dart';
// import '../../models/home_view_model.dart';
// import '../cart/widgets/cart_items.dart';
// import '../../../../common/widgets/appbar/appbar.dart';
// import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
// import 'widgets/billing_address_section.dart';
// import 'widgets/billing_payment_section.dart';
// import 'widgets/installment_plan.dart';
// import 'widgets/total_order.dart';
// import '../home/home.dart';
//
// class CheckoutScreen extends StatelessWidget {
//   const CheckoutScreen({super.key});
//
//   static final cartController = Get.find<HomeViewModel>();
//
//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = CustomHelperFunctions.isDarkMode(context);
//     final orderController = Get.find<OrderController>();
//     final bankController = Get.find<BankAccountController>();
//     final checkoutController = Get.find<CheckoutController>();
//     Get.put(BankAccountController());
//     return Scaffold(
//       appBar: CustomAppbar(
//         showBackArrow: true,
//         automaticallyImplyLeading: true,
//         title: Text(
//           'Order Reviews',
//           style: Theme.of(context).textTheme.headlineSmall,
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//         child: Column(
//           children: [
//             const CartItems(
//               showAddRemoveButtons: false,
//             ),
//             const SizedBox(height: CustomSizes.spaceEtwSections),
//             _buildOrderDetailsSection(context, isDarkMode, bankController, checkoutController),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//         child: ElevatedButton(
//           // onPressed: () => _handleContinuePress(context, orderController, bankController, checkoutController),
//           onPressed: () {  },
//           child: const Text('Continue'),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildOrderDetailsSection(BuildContext context, bool isDarkMode, BankAccountController bankController, CheckoutController checkoutController) {
//     return RoundedContainer(
//       backgroundColor: isDarkMode ? CustomColors.dark : CustomColors.white,
//       showBorder: true,
//       padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//       child: Column(
//         children: [
//           const SizedBox(height: CustomSizes.sm),
//           const InstallmentPlan(),
//           const SizedBox(height: CustomSizes.spaceEtwSections),
//           _buildTotalOrderInfo(),
//           const SizedBox(height: CustomSizes.spaceEtwSections),
//           _buildBillingPaymentSection(context, bankController, checkoutController),
//           const SizedBox(height: CustomSizes.spaceBtwItems),
//           _buildBankAccountSection(context, bankController),
//           const SizedBox(height: CustomSizes.spaceBtwItems),
//           const TBillingAddressSection(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBillingPaymentSection(BuildContext context, BankAccountController bankController, CheckoutController checkoutController) {
//     return TBillingPaymentSection(
//       onSelectPaymentMethod: (bankId) async {
//         await bankController.fetchUserAccountsByBankId(bankId);
//       },
//     );
//   }
//
//   Widget _buildTotalOrderInfo() {
//     return Column(
//       children: [
//         TotalOrder(
//           text: 'Total price',
//           price: cartController.totalPrice.truncate().toString(),
//         ),
//         const SizedBox(height: CustomSizes.spaceBtwItems),
//         Obx(() => TotalOrder(
//           text: 'Price after installment',
//           price: cartController.totalPriceAfterInstallment.value.truncate().toString(),
//         )),
//       ],
//     );
//   }
//
//   Widget _buildBankAccountSection(BuildContext context, BankAccountController bankController) {
//     return RoundedContainer(
//       showBorder: true,
//       padding: const EdgeInsets.all(CustomSizes.md),
//       child: Form(
//         key: bankController.bankAccountFormKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Enter Your Bank Account Number',
//               style: Theme.of(context).textTheme.bodyLarge,
//             ),
//             const SizedBox(height: CustomSizes.spaceBtwItems),
//             Obx(() => TextFormField(
//               controller: bankController.accountNumber,
//               decoration: InputDecoration(
//                 labelText: 'Bank Account Number',
//                 prefixIcon: const Icon(Iconsax.bank),
//                 errorText: bankController.accountNumberError.value.isEmpty
//                     ? null
//                     : bankController.accountNumberError.value,
//               ),
//               validator: (value) => value!.isEmpty ? 'Please enter your account number' : null,
//             )),
//             const SizedBox(height: CustomSizes.spaceBtwItems),
//             Text(
//               'Enter Your Bank Password',
//               style: Theme.of(context).textTheme.bodyLarge,
//             ),
//             const SizedBox(height: CustomSizes.spaceBtwItems),
//             Obx(() => TextFormField(
//               controller: bankController.password,
//               obscureText: bankController.hidePassword.value,
//               decoration: InputDecoration(
//                 labelText: 'Bank Password',
//                 prefixIcon: const Icon(Iconsax.password_check),
//                 suffixIcon: IconButton(
//                   onPressed: () => bankController.hidePassword.value = !bankController.hidePassword.value,
//                   icon: Icon(bankController.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
//                 ),
//                 errorText: bankController.passwordError.value.isEmpty
//                     ? null
//                     : bankController.passwordError.value,
//               ),
//               validator: (value) => value!.isEmpty ? 'Please enter your password' : null,
//             )),
//             const SizedBox(height: CustomSizes.spaceBtwItems),
//             Obx(() {
//               final userAccounts = bankController.userBankAccounts;
//               return userAccounts.isNotEmpty
//                   ? Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Select a user account:',
//                     style: Theme.of(context).textTheme.bodyLarge,
//                   ),
//                   ...userAccounts.map((userAccount) => RadioListTile<UserBankAccountModel>(
//                     title: Text(userAccount.accountNumber),
//                     value: userAccount,
//                     groupValue: bankController.selectedUser.value,
//                     onChanged: (value) {
//                       bankController.selectedUser.value = value;
//                       bankController.accountNumber.text = value!.accountNumber;
//                       bankController.password.text = value.password;
//                     },
//                   )),
//                 ],
//               )
//                   : const SizedBox.shrink();
//             }),
//             Obx(() {
//               if (bankController.accountNumberError.isNotEmpty || bankController.passwordError.isNotEmpty) {
//                 return Column(
//                   children: [
//                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                     Text(
//                       bankController.accountNumberError.value.isEmpty
//                           ? bankController.passwordError.value
//                           : bankController.accountNumberError.value,
//                       style: const TextStyle(color: Colors.red),
//                     ),
//                   ],
//                 );
//               }
//
//               return const SizedBox.shrink();
//             }),
//           ],
//         ),
//       ),
//     );
//   }
//
// // void _handleContinuePress(BuildContext context, OrderController orderController, BankAccountController bankController, CheckoutController checkoutController) async {
// //   if (bankController.bankAccountFormKey.currentState?.validate() ?? false) {
// //     final selectedBankId = checkoutController.selectedPaymentMethod.value.bankId;
// //
// //     // Wait for user accounts to be fetched
// //     await bankController.fetchUserAccountsByBankId(selectedBankId);
// //
// //     final userAccounts = bankController.userBankAccounts;
// //
// //     if (userAccounts.isNotEmpty) {
// //       final userData = bankController.validateUserAccount(userAccounts);
// //
// //       if (userData != null) {
// //         final totalAmount = cartController.totalPriceAfterInstallment.value;
// //
// //         if (totalAmount > 0) {
// //           orderController.processorder(totalAmount);
// //           Get.snackbar('Success', 'Bank details validated successfully.', snackPosition: SnackPosition.BOTTOM);
// //         } else {
// //           Get.offAll(() => const HomeScreen());
// //         }
// //       } else {
// //         _showErrorSnackBar('Validation Error', 'Bank account or password incorrect.');
// //       }
// //     } else {
// //       _showErrorSnackBar('User Error', 'No user accounts found for the selected bank.');
// //     }
// //   }
// // }  void _showErrorSnackBar(String title, String message) {
// //   Get.snackbar(
// //     title,
// //     message,
// //     snackPosition: SnackPosition.BOTTOM,
// //     backgroundColor: Colors.red,
// //   );
//
// }