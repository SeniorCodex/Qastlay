import 'dart:convert';
import 'package:uuid/uuid.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../api/push_notifications.dart';
import '../../../common/widgets/success_screen/success_screen.dart';
import '../../../data/repositories/authentication/repositories_authentication.dart';
import '../../../data/repositories/order/order_repository.dart';
import '../../../navigation_menu.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/loaders.dart';
import '../../personalization/controllers/address_controller.dart';
import '../models/installment_tracking_model.dart';
import '../models/oders_model.dart';
import '../screens/checkout/widgets/installment_plan.dart';
import 'cart_controller.dart';
import 'checkout_controller.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find<OrderController>();

  /// Variables
  final cartController = Get.find<CartController>();
  final addressController = AddressController.instance;
  final checkoutController = CheckoutController.instance;
  final orderRepository = Get.put(OrderRepository());

  /// Fetch user's order history
  Future<List<OrdersModel>> fetchUserOrders() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders;
    } catch (e) {
      print(e.toString());
      TLoaders.warningSnackBar(title: 'Oh Snaps!', message: e.toString());
      return [];
    }
  }

  /// Process an order
  Future<void> processOrder(double totalAmount, double totalPrice,
      String studentNumber, {int? totalPayments, String? status}) async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      if (userId == null) {
        throw Exception('User ID is null');
      }

      // Default logic to determine totalPayments dynamically if not provided
      totalPayments ??= getDefaultTotalPayments(totalAmount);
      status ??= 'In Progress';  // Default logic or provided status

      final order = OrdersModel(
        id: const Uuid().v4(),
        userId: userId,
        status: OrderStatus.pending,
        totalAmount: totalAmount,
        totalPrice: totalPrice,
        orderDate: DateTime.now(),
        paymentMethod: checkoutController.selectedPaymentMethod.value.name,
        address: addressController.selectedAddress.value,
        deliveryDate: DateTime.now(),
        items: cartController.cartItems.toList(),
        installmentPlan: InstallmentPlan.cartController.selectedMonthPlan.value,
        studentNumber: studentNumber,
      );

      await orderRepository.saveOrder(order, userId);

      // Calculate and Assign Installment Amounts
      final installmentAmount = totalAmount / totalPayments;
      final remainingAmount = totalAmount; // Initially total amount as we have not made any payment yet

      // Save installment tracking details
      final installmentTracking = InstallmentTrackingModel(
        id: const Uuid().v4(),
        orderId: order.id,
        userId: userId,
        installmentAmount: installmentAmount, // Calculate actual installment amount
        installmentDate: DateTime.now(),
        totalPayments: totalPayments,
        currentPayment: 0,
        status: status,
        totalPrice: totalPrice,
        installmentPlan: InstallmentPlan.cartController.selectedMonthPlan.value,
        remainingAmount: remainingAmount, // Set the totalAmount as the initial remaining amount
      );

      // Send notification
      final notificationPayload = jsonEncode({'orderId': order.id});
      await PushNotifications.showSimpleNotification(
        title: 'Order Completed',
        body: 'Our office Location is Khartoum, Arabe Market, Emirates Building, Office No.5 come to receive your order.',
        payload: notificationPayload,
      );
      await _storeNotificationInFirestore(order.id, 'Order processed successfully');

      Get.off(() => SuccessScreen(
        image: CustomImages.checked,
        title: 'Payment Success!',
        subTitle: 'Your order will be processed soon!',
        onPressed: () => Get.offAll(() => const NavigationMenu()),
      ));
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Determine default totalPayments based on the order amount
  int getDefaultTotalPayments(double totalAmount) {
    // Example logic to determine totalPayments dynamically:
    if (totalAmount > 1000) return 12;
    if (totalAmount > 500) return 6;
    return 3;
  }

  Future<void> _storeNotificationInFirestore(String orderId, String message) async {
    final userId = AuthenticationRepository.instance.authUser!.uid;
    CollectionReference notifications = FirebaseFirestore.instance.collection('notifications');

    await notifications.add({
      'userId': userId,
      'orderId': orderId,
      'message': message,
      'timestamp': DateTime.now(),
    });
  }
}

