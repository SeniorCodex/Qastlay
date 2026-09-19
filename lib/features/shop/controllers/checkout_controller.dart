import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../common/widgets/texts/section_heading.dart';
import '../../../utils/constants/sizes.dart';
import '../models/oders_model.dart';
import '../models/payment_merhod_model.dart';
import '../screens/checkout/widgets/payment_tile.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => Get.find();
  var selectedInstallmentPlan = 1.obs;

  final Rx<PaymentMethodModel> selectedPaymentMethod = PaymentMethodModel.empty().obs;
  final RxList<PaymentMethodModel> paymentMethods = <PaymentMethodModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _fetchPaymentMethodsFromFirebase();
  }



  void saveOrder(OrdersModel order) {
    // This is where the actual save to Firestore or any backend service would happen
    // For demonstration, I'm using a simple print statement
    // In production, you might use Firestore or HTTP client to save the order details in a database

    // Example: Saving the order to Firestore
    // FirebaseFirestore.instance.collection('orders').add(order.toMap());

    // For now, just show a snackbar after order is processed
    Get.snackbar('Order Processed', 'Your order has been successfully processed!');
  }
  // Method to fetch payment methods from Firebase
  void _fetchPaymentMethodsFromFirebase() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance.collection('Banks').get();
      paymentMethods.value = querySnapshot.docs.map((doc) {
        return PaymentMethodModel.fromFirestore(doc.data());
      }).toList();

      // Set a default payment method if needed
      if (paymentMethods.isNotEmpty) {
        selectedPaymentMethod.value = paymentMethods.first;
        print('paymentMethods: ${paymentMethods.length} methods fetched');
      }
    } catch (e) {
      print('Error fetching payment methods: $e');
    }
  }

  void selectPaymentMethod(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(CustomSizes.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  title: 'Select Payment Method',
                  showActionButton: false,
                ),
                const SizedBox(height: CustomSizes.spaceEtwSections),
                Obx(
                      () => Column(
                    children: paymentMethods.map((method) {
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              selectedPaymentMethod.value = method;
                              Navigator.of(context).pop();  // Close the bottom sheet on selection
                            },
                            child: TPaymentTile(paymentMethod: method),
                          ),
                          const SizedBox(height: CustomSizes.spaceEtwSections / 2),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}