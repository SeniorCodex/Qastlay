import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/screens/order/widgets/torder_list_items.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../personalization/controllers/address_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/checkout_controller.dart';
import '../../controllers/order_controller.dart';
class OrderScreen extends StatelessWidget {
  OrderScreen({super.key}) {
    // Initialize controllers
    Get.put(OrderController());
    Get.put(CartController());
    Get.put(AddressController());
    Get.put(CheckoutController());  // Add CheckoutController here
  }


  @override
  Widget build(BuildContext context) {


    final orderController = Get.find<OrderController>(); // Now this should work

    return Scaffold(
      /// -- AppBar
      appBar: CustomAppbar(
        title: Text('My Orders', style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(CustomSizes.defaultSpace),
        child: TOrderListItems(), // Display the order list items
      ),
    );


  }
}

// return Scaffold(
//   appBar: AppBar(title: const Text('Order History')),
//   body: Padding(
//     padding: const EdgeInsets.all(CustomSizes.defaultSpace),
//     child: Obx(() {
//       final orders = orderController.ordersList;
//
//       return orders.isEmpty
//           ? const Center(child: Text('Order list is empty!'))
//           : ListView.builder(
//         itemCount: orders.length,
//         itemBuilder: (_, index) {
//           final order = orders[index];
//           final productDetails = orderController.getCartProductDetailsList(order.products);
//
//           return Column(
//             children: [
//               OrdersListItems(
//                 orderId: order.id,
//                 orderDate: order.orderDate,
//                 productDetails: productDetails,
//               ),
//               const SizedBox(height: 16.0),
//             ],
//           );
//         },
//       );
//     }),
//   ),
// );