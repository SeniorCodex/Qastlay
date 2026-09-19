// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:qastlay/features/shop/models/home_view_model.dart';
// import 'package:qastlay/features/shop/screens/cart/widgets/cart_items.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/billing_address_section.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/billing_payment_section.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/installment_plan.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/total_order.dart';
// import 'package:qastlay/utils/constants/colors.dart';
// import 'package:qastlay/utils/constants/sizes.dart';
// import 'package:qastlay/utils/functions/helper_function.dart';
//
// import '../../../../common/widgets/appbar/appbar.dart';
// import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
// import '../../../../data/repositories/order/order_repository.dart';
// import '../../../../navigation_menu.dart';
// import '../../../../utils/popups/loaders.dart';
// import '../../controllers/bank_account_controller.dart';
// import '../../controllers/cart_controller.dart';
// import '../../controllers/checkout_controller.dart';
// import '../../controllers/order_controller.dart';
// import '../../controllers/student_number_controller.dart';
// import '../home/home.dart';
//
// class CheckoutScreen extends StatelessWidget {
//   const CheckoutScreen({super.key});
//
//   static void initializeControllers() {
//     Get.lazyPut(() => BankAccountController());
//     Get.lazyPut(() => CartController());
//     Get.lazyPut(() => CheckoutController());
//     Get.lazyPut(() => OrderController());
//     Get.lazyPut(() => StudentNumberController());
//     Get.put(OrderRepository());
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Initialize controllers if not already done
//     initializeControllers();
//
//     final dark = CustomHelperFunctions.isDarkMode(context);
//     final bankController = Get.find<BankAccountController>();
//     final studentNumber = Get.find<StudentNumberController>();
//     final cartController = Get.find<HomeViewModel>();
//     final checkoutController = Get.find<CheckoutController>();
//     final orderController = Get.find<OrderController>();
//     final GlobalKey<FormState> installmentFormKey = GlobalKey<FormState>();
//
//     Future<void> showConfirmationDialog(
//         BuildContext context,
//         Function onConfirm,
//         Function onCancel,
//         ) async {
//       return showDialog<void>(
//         context: context,
//         barrierDismissible: false,
//         builder: (BuildContext dialogContext) {
//           return AlertDialog(
//             title: const Text('Confirm Payment'),
//             content: Text(
//               'Do you agree to deduct SDG ${cartController.totalPriceAfterInstallment.value.toStringAsFixed(2)} from your bank account every month for ${cartController.selectedMonthPlan.value} months?',
//             ),
//             actions: <Widget>[
//               TextButton(
//                 child: const Text('Cancel'),
//                 onPressed: () {
//                   Navigator.of(dialogContext).pop();
//                   onCancel();
//                 },
//               ),
//               TextButton(
//                 child: const Text('Confirm'),
//                 onPressed: () {
//                   Navigator.of(dialogContext).pop();
//                   onConfirm();
//                 },
//               ),
//             ],
//           );
//         },
//       );
//     }
//
//     return WillPopScope(
//       onWillPop: () async => true,
//       child: Scaffold(
//         appBar: CustomAppbar(
//           showBackArrow: true,
//           automaticallyImplyLeading: true,
//           title: Text('Order Reviews', style: Theme.of(context).textTheme.headlineSmall),
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//             child: Column(
//               children: [
//                 const CartItems(showAddRemoveButtons: false),
//                 const SizedBox(height: CustomSizes.spaceEtwSections),
//                 RoundedContainer(
//                   backgroundColor: dark ? CustomColors.dark : CustomColors.white,
//                   showBorder: true,
//                   child: Padding(
//                     padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: CustomSizes.sm),
//                         InstallmentPlan(formKey: installmentFormKey),
//                         const SizedBox(height: CustomSizes.spaceEtwSections),
//                         TotalOrder(
//                           text: 'Total price',
//                           price: cartController.totalPrice.toStringAsFixed(2),
//                         ),
//                         const SizedBox(height: CustomSizes.spaceBtwItems),
//                         Obx(
//                               () {
//                             return TotalOrder(
//                               text: 'Price after installment',
//                               price: cartController.totalPriceAfterInstallment.value.toStringAsFixed(2),
//                             );
//                           },
//                         ),
//                         const SizedBox(height: CustomSizes.spaceEtwSections),
//                         const TBillingPaymentSection(),
//                         const SizedBox(height: CustomSizes.spaceBtwItems),
//                         RoundedContainer(
//                           backgroundColor: dark ? CustomColors.dark : CustomColors.white,
//                           showBorder: true,
//                           padding: const EdgeInsets.all(CustomSizes.md),
//                           child: Column(
//                             children: [
//                               Form(
//                                 key: bankController.bankAccountFormKey,
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Enter Your Bank Account Number',
//                                       style: Theme.of(context).textTheme.bodyLarge,
//                                     ),
//                                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                                     Obx(
//                                           () {
//                                         return TextFormField(
//                                           controller: bankController.accountNumberController,
//                                           decoration: InputDecoration(
//                                             labelText: 'Bank Account Number',
//                                             prefixIcon: const Icon(Iconsax.bank),
//                                             errorText: bankController.accountNumberError.value.isEmpty
//                                                 ? null
//                                                 : bankController.accountNumberError.value,
//                                           ),
//                                           validator: bankController.validateAccountNumber,
//                                         );
//                                       },
//                                     ),
//                                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                                     Text(
//                                       'Enter Your Bank Password',
//                                       style: Theme.of(context).textTheme.bodyLarge,
//                                     ),
//                                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                                     Obx(
//                                           () {
//                                         return TextFormField(
//                                           controller: bankController.passwordController,
//                                           obscureText: bankController.hidePassword.value,
//                                           decoration: InputDecoration(
//                                             labelText: 'Bank Password',
//                                             prefixIcon: const Icon(Iconsax.password_check),
//                                             suffixIcon: IconButton(
//                                               onPressed: () => bankController.togglePasswordVisibility(),
//                                               icon: Icon(
//                                                 bankController.hidePassword.value
//                                                     ? Iconsax.eye_slash
//                                                     : Iconsax.eye,
//                                               ),
//                                             ),
//                                             errorText: bankController.passwordError.value.isEmpty
//                                                 ? null
//                                                 : bankController.passwordError.value,
//                                           ),
//                                           validator: bankController.validatePassword,
//                                         );
//                                       },
//                                     ),
//                                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                                     Text(
//                                       'University Student Number',
//                                       style: Theme.of(context).textTheme.bodyLarge,
//                                     ),
//                                     const SizedBox(height: CustomSizes.spaceBtwItems),
//                                   ],
//                                 ),
//                               ),
//                               Form(
//                                 key: studentNumber.studentNumberFormKey,
//                                 child: Column(
//                                   children: [
//                                     Obx(
//                                           () => TextFormField(
//                                         controller: studentNumber.studentNumberController,
//                                         decoration: InputDecoration(
//                                           labelText: 'University Student Number',
//                                           prefixIcon: const Icon(Iconsax.user),
//                                           errorText: studentNumber.studentNumberError.value.isEmpty
//                                               ? null
//                                               : studentNumber.studentNumberError.value,
//                                         ),
//                                         validator: (value) =>
//                                         value!.isNotEmpty ? null : 'Please enter your university student number',
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: CustomSizes.spaceBtwItems),
//                         const TBillingAddressSection(),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: Padding(
//           padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//           child: ElevatedButton(
//             onPressed: () async {
//               if (installmentFormKey.currentState!.validate() &&
//                   bankController.bankAccountFormKey.currentState!.validate() &&
//                   studentNumber.studentNumberFormKey.currentState!.validate()) {
//
//                 final totalPriceAfterInstallment = cartController.totalPriceAfterInstallment.value;
//                 final selectedMonths = cartController.selectedMonthPlan.value; // Remain as int
//                 final studentNumberValue = studentNumber.studentNumberController.text;
//
//                 // Validate if the student number exists
//                 final isStudentNumberValid = await studentNumber.validateStudentNumber(studentNumberValue);
//
//                 // Get the user account if valid
//                 final userAccount = await bankController.validateAccount();
//
//                 if (isStudentNumberValid && userAccount != null) {
//                   if (totalPriceAfterInstallment > userAccount.amount) {
//                     TLoaders.errorSnackBar(
//                       title: 'Error',
//                       message: 'Insufficient balance for the total amount.',
//                     );
//                   } else {
//                     // Show confirmation dialog before proceeding
//                     showConfirmationDialog(
//                       context,
//                           () {
//                         // On confirm, process the order
//                         orderController.processOrder(
//                           totalPriceAfterInstallment,
//                           selectedMonths.toDouble(), // Convert to double
//                           studentNumberValue,
//                         );
//
//                         // Start the installment timer
//                         bankController.startInstallmentTimer(
//                           userAccount,
//                           totalPriceAfterInstallment, // Correct type
//                           selectedMonths, // Correct type
//                         );
//
//                         // Clear data
//                         cartController.clearCart();
//                         installmentFormKey.currentState!.reset();
//                         bankController.bankAccountFormKey.currentState!.reset();
//                         bankController.accountNumberController.clear();
//                         bankController.passwordController.clear();
//                         studentNumber.studentNumberController.clear();
//
//                         // Navigate to the home screen
//
//                       },
//                           () {
//                         // On cancel, reset forms
//                         Get.offAll(() => const NavigationMenu());
//                         installmentFormKey.currentState!.reset();
//                         bankController.bankAccountFormKey.currentState!.reset();
//                         bankController.accountNumberController.clear();
//                         bankController.passwordController.clear();
//                         studentNumber.studentNumberController.clear();
//                         cartController.clearCart();
//                       },
//                     );
//                   }
//                 }
//               }
//             },
//             child: const Text('Continue'),
//           ),
//         ),
//       ),
//     );
//   }
// }