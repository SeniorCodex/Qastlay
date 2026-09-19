// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:qastlay/features/shop/screens/cart/widgets/cart_items.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/billing_address_section.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/billing_payment_section.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/installment_plan.dart';
// import 'package:qastlay/features/shop/screens/checkout/widgets/total_order.dart';
// import 'package:qastlay/utils/constants/colors.dart';
// import 'package:qastlay/utils/constants/sizes.dart';
// import 'package:qastlay/utils/functions/helper_function.dart';
// import '../../../../common/widgets/appbar/appbar.dart';
// import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
// import '../../controllers/bank_account_controller.dart';
// import '../../controllers/checkout_controller.dart';
// import '../../controllers/order_controller.dart';
// import '../../models/home_view_model.dart';
// import '../home/home.dart';
//
// class CheckoutScreen extends StatelessWidget {
//   const CheckoutScreen({super.key});
//
//   static final cartController = Get.find<HomeViewModel>();
//
//   @override
//   Widget build(BuildContext context) {
//     final dark = CustomHelperFunctions.isDarkMode(context);
//     // final orderController = Get.put(OrderController());
//     final bankController = Get.find<BankAccountController>();
//     final checkoutController = Get.find<CheckoutController>();
//     final OrderController orderController = Get.find<OrderController>();
//
//     return Scaffold(
//       appBar: CustomAppbar(
//         showBackArrow: true,
//         automaticallyImplyLeading: true,
//         title: Text('Order Reviews',
//             style: Theme.of(context).textTheme.headlineSmall),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//           child: Column(
//             children: [
//               const CartItems(
//                 showAddRemoveButtons: false,
//               ),
//               const SizedBox(height: CustomSizes.spaceEtwSections),
//               RoundedContainer(
//                 backgroundColor: dark ? CustomColors.dark : CustomColors.white,
//                 showBorder: true,
//                 child: Padding(
//                   padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: CustomSizes.sm),
//                       const InstallmentPlan(),
//                       const SizedBox(height: CustomSizes.spaceEtwSections),
//                       TotalOrder(
//                         text: 'Total price',
//                         price: cartController.totalPrice.truncate().toString(),
//                       ),
//                       const SizedBox(height: CustomSizes.spaceBtwItems),
//                       Obx(
//                             () => TotalOrder(
//                           text: 'Price after installment',
//                           price: cartController.totalPriceAfterInstallment.value
//                               .truncate()
//                               .toString(),
//                         ),
//                       ),
//                       const SizedBox(height: CustomSizes.spaceEtwSections),
//
//                       const TBillingPaymentSection(),
//                       const SizedBox(height: CustomSizes.sm),
//
//                       RoundedContainer(
//                         showBorder: true,
//                         padding: const EdgeInsets.all(CustomSizes.md),
//                         child: Form(
//                           key: bankController.bankAccountFormKey,
//                           child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Enter Your Bank Account Number',
//                                   style: Theme.of(context).textTheme.bodyLarge,
//                                 ),
//                                 const SizedBox(height: CustomSizes.spaceBtwItems),
//                                 Obx(() => TextFormField(
//                                   controller: bankController.accountNumber,
//                                   decoration: InputDecoration(
//                                     labelText: 'Bank Account Number',
//                                     prefixIcon: const Icon(Iconsax.bank),
//                                     errorText: bankController.accountNumberError.value.isEmpty
//                                         ? null
//                                         : bankController.accountNumberError.value,
//                                   ),
//                                   validator: bankController.validateAccountNumber,
//                                 )),
//                                 const SizedBox(height: CustomSizes.spaceBtwItems),
//                                 Text(
//                                   'Enter Your Bank Password',
//                                   style: Theme.of(context).textTheme.bodyLarge,
//                                 ),
//                                 const SizedBox(height: CustomSizes.spaceBtwItems),
//                                 Obx(() => TextFormField(
//                                   controller: bankController.password,
//                                   obscureText: bankController.hidePassword.value,
//                                   decoration: InputDecoration(
//                                     labelText: 'Bank Password',
//                                     prefixIcon: const Icon(Iconsax.password_check),
//                                     suffixIcon: IconButton(
//                                       onPressed: () => bankController.togglePasswordVisibility(),
//                                       icon: Icon(bankController.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
//                                     ),
//                                   ),
//                                 )),
//                                 const SizedBox(height: CustomSizes.spaceBtwItems),
//                               ]
//                           ),
//                         ),
//                       ),
//                       const TBillingAddressSection(),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//         child: ElevatedButton(
//           onPressed: () {
//
//             final totalAmount =
//                 cartController.totalPriceAfterInstallment.value; // Access the .value property
//             if (totalAmount > 0) {
//               orderController
//                   .processorder(totalAmount); // Pass the double value
//             } else {
//               Get.offAll(() => const HomeScreen());
//             }
//           },
//           child: const Text('Continue'),
//         ),
//       ),
//     );
//   }
// }
//
//
