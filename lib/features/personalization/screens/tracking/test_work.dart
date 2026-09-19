// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import '../../../../../common/widgets/custom_shapes/container/rounded_container.dart';
// import '../../../../../navigation_menu.dart';
// import '../../../../../utils/constants/colors.dart';
// import '../../../../../utils/constants/sizes.dart';
// import '../../../../../utils/functions/helper_function.dart';
// import '../../../../common/styles/shadows.dart';
// import '../../../../common/widgets/appbar/appbar.dart';
// import '../../../shop/controllers/order_controller.dart';
// import '../../../shop/models/oders_model.dart';
//
// class InstallmentTrackingScreen extends StatefulWidget {
//   const InstallmentTrackingScreen({super.key});
//
//   @override
//   _InstallmentTrackingScreenState createState() => _InstallmentTrackingScreenState();
// }
//
// class _InstallmentTrackingScreenState extends State<InstallmentTrackingScreen> {
//   late Future<List<OrdersModel>> futureOrders;
//
//   @override
//   void initState() {
//     super.initState();
//     final OrderController controller = Get.find<OrderController>();
//     futureOrders = fetchAndSortOrders(controller);
//   }
//
//   Future<List<OrdersModel>> fetchAndSortOrders(OrderController controller) async {
//     final orders = await controller.fetchUserOrders();
//     orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
//     return orders;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final dark = CustomHelperFunctions.isDarkMode(context);
//
//     return FutureBuilder<List<OrdersModel>>(
//       future: futureOrders,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (snapshot.hasError) {
//           return Center(child: Text('Error: ${snapshot.error}'));
//         }
//
//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return Container(
//             color: Colors.white,
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Iconsax.money, size: 60, color: Colors.grey),
//                   const SizedBox(height: 16),
//                   Text(
//                     'No Installments Yet!',
//                     style: Theme.of(context).textTheme.bodyMedium,
//                   ),
//                   const SizedBox(height: 8),
//                   TextButton(
//                     onPressed: () => Get.off(() => const NavigationMenu()),
//                     child: const Text(
//                       "Let's fill it",
//                       style: TextStyle(color: CustomColors.primary),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }
//
//         final List<OrdersModel> orders = snapshot.data!;
//
//         return Scaffold(
//           appBar: CustomAppbar(
//             title: Text('Installment Tracking', style: Theme.of(context).textTheme.headlineSmall),
//             showBackArrow: true,
//           ),
//           body: ListView.separated(
//             padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//             itemCount: orders.length,
//             separatorBuilder: (context, index) => const SizedBox(height: CustomSizes.spaceBtwItems),
//             itemBuilder: (context, index) {
//               final OrdersModel order = orders[index];
//               final double remainingAmount = order.totalAmount - order.totalAmount; // Adjust this line based on the actual calculation logic for remaining amount
//
//               return Container(
//                 decoration: BoxDecoration(
//                   boxShadow: [ShadowStyle.verticalProductShadow],
//                   borderRadius: BorderRadius.circular(CustomSizes.productImageRadius),
//                   color: Colors.white, // Set container background to white
//                 ),
//                 child: RoundedContainer(
//                   showBorder: true,
//                   child: Padding(
//                     padding: const EdgeInsets.all(CustomSizes.md),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             const Icon(Iconsax.money, color: CustomColors.primary),
//                             const SizedBox(width: CustomSizes.spaceBtwItems / 2),
//                             Text(
//                               'Track the installments',
//                               style: Theme.of(context).textTheme.bodyLarge!.apply(
//                                 color: CustomColors.primary,
//                                 fontWeightDelta: 1,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: CustomSizes.spaceBtwItems),
//                         _buildInfoRow(context, 'Your Total Cart Item', 'SDG ${order.totalPrice.toStringAsFixed(2)}'),
//                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
//                         _buildInfoRow(context, 'You Paid installment', 'SDG ${order.totalAmount.toStringAsFixed(2)}'),
//                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
//                         _buildInfoRow(context, 'You selected plan', '${order.installmentPlan} Months'), // Adjust this line if it's not the intended display
//                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
//
//                         _buildInfoRow(context, 'You Still have to pay', 'SDG ${order.totalAmount.toStringAsFixed(2)}',isError: true),
//                         // _buildInfoRow(context, 'You Still have to pay', 'SDG ${remainingAmount.toStringAsFixed(2)}', isError: true),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildInfoRow(BuildContext context, String label, String value, {bool isError = false}) {
//     return RoundedContainer(
//       showBorder: true,
//       child: Padding(
//         padding: const EdgeInsets.all(CustomSizes.md),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               label,
//               style: isError
//                   ? Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.redAccent)
//                   : Theme.of(context).textTheme.bodyLarge,
//             ),
//             const SizedBox(width: CustomSizes.spaceBtwItems),
//             Text(
//               value,
//               style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: isError ? Colors.redAccent : null,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:iconsax/iconsax.dart';
// // import '../../../../../common/widgets/custom_shapes/container/rounded_container.dart';
// // import '../../../../../navigation_menu.dart';
// // import '../../../../../utils/constants/colors.dart';
// // import '../../../../../utils/constants/sizes.dart';
// // import '../../../../../utils/functions/helper_function.dart';
// // import '../../../../common/styles/shadows.dart';
// // import '../../../../common/widgets/appbar/appbar.dart';
// // import '../../../shop/controllers/order_controller.dart';
// // import '../../../shop/models/oders_model.dart';
// //
// // class InstallmentTrackingScreen extends StatelessWidget {
// //   const InstallmentTrackingScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final OrderController controller = Get.find<OrderController>();
// //     final dark = CustomHelperFunctions.isDarkMode(context);
// //
// //     return FutureBuilder<List<OrdersModel>>(
// //       future: controller.fetchUserOrders(),
// //       builder: (context, snapshot) {
// //         if (snapshot.connectionState == ConnectionState.waiting) {
// //           return const Center(child: CircularProgressIndicator());
// //         }
// //
// //         if (snapshot.hasError) {
// //           return Center(child: Text('Error: ${snapshot.error}'));
// //         }
// //
// //         if (!snapshot.hasData || snapshot.data!.isEmpty) {
// //           return Container(
// //             color: Colors.white,
// //             child: Center(
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   const Icon(Iconsax.money, size: 60, color: Colors.grey),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     'No Installments Yet!',
// //                     style: Theme.of(context).textTheme.bodyMedium,
// //                   ),
// //                   const SizedBox(height: 8),
// //                   TextButton(
// //                     onPressed: () => Get.off(() => const NavigationMenu()),
// //                     child: const Text(
// //                       "Let's fill it",
// //                       style: TextStyle(color: CustomColors.primary),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         }
// //
// //         final List<OrdersModel> orders = snapshot.data!;
// //
// //         return Scaffold(
// //           appBar: CustomAppbar(
// //             title: Text('Installment Tracking', style: Theme.of(context).textTheme.headlineSmall),
// //             showBackArrow: true,
// //           ),
// //
// //           body: ListView.separated(
// //
// //             padding: const EdgeInsets.all(CustomSizes.defaultSpace),
// //             itemCount: orders.length,
// //             separatorBuilder: (context, index) => const SizedBox(height: CustomSizes.spaceBtwItems),
// //             itemBuilder: (context, index) {
// //             final OrdersModel order = orders[index];
// //               final double remainingAmount = order.totalPrice - order.totalAmount;
// //               return Container(
// //                 decoration: BoxDecoration(
// //                   boxShadow: [ShadowStyle.verticalProductShadow],
// //                   borderRadius: BorderRadius.circular(CustomSizes.productImageRadius),
// //                   color: Colors.white, // Set container background to white
// //                 ),
// //                 child: RoundedContainer(
// //                   showBorder: true,
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(CustomSizes.md),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                        Row(
// //                          children: [
// //                          const Icon(Iconsax.money,color:CustomColors.primary),
// //                          const SizedBox(width: CustomSizes.spaceBtwItems / 2),
// //                          Text(
// //                            'Track the installments',
// //                            style: Theme.of(context)
// //                                .textTheme
// //                                .bodyLarge!
// //                                .apply(
// //                              color: CustomColors.primary,
// //                              fontWeightDelta: 1,
// //                            ),
// //                            // style: Theme.of(context).textTheme.titleMedium?.copyWith(CustomColors.primary),
// //                          ),
// //                        ],),
// //                         const SizedBox(height: CustomSizes.spaceBtwItems ),
// //                         RoundedContainer(
// //                           showBorder: true,
// //                           child: Padding(
// //                             padding: const EdgeInsets.all(CustomSizes.md),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 Text(
// //                                   'Your Total Cart Item ',
// //                                   style: Theme.of(context).textTheme.bodyLarge,
// //                                 ),
// //                                 const SizedBox(width: CustomSizes.spaceBtwItems),
// //                                 Text(
// //                                   'SDG ${order.totalPrice.toStringAsFixed(2)}',
// //                                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
// //                         RoundedContainer(
// //                           showBorder: true,
// //                           child: Padding(
// //                             padding: const EdgeInsets.all(CustomSizes.md),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 Text(
// //                                   'You Paid installment ',
// //                                   style: Theme.of(context).textTheme.bodyLarge,
// //                                 ),
// //                                 const SizedBox(width: CustomSizes.spaceBtwItems),
// //                                 Text(
// //                                   'SDG ${order.totalAmount.toStringAsFixed(2)}',
// //                                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
// //                         RoundedContainer(
// //                           showBorder: true,
// //                           child: Padding(
// //                             padding: const EdgeInsets.all(CustomSizes.md),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 Text(
// //                                   'You selected plan ',
// //                                   style: Theme.of(context).textTheme.bodyLarge,
// //                                 ),
// //                                 const SizedBox(width: CustomSizes.spaceBtwItems),
// //                                 Text(
// //                                   '${order.installmentPlan} Months',
// //                                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(height: CustomSizes.spaceBtwItems / 2),
// //                         RoundedContainer(
// //                           showBorder: true,
// //                           child: Padding(
// //                             padding: const EdgeInsets.all(CustomSizes.md),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 Text(
// //                                   'You Still have to pay ',
// //                                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.redAccent),
// //                                 ),
// //                                 const SizedBox(width: CustomSizes.spaceBtwItems),
// //                                 Text(
// //                                   'SDG ${remainingAmount.toStringAsFixed(2)}',
// //                                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.redAccent,fontWeight: FontWeight.bold),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }