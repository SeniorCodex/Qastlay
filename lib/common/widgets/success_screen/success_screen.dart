import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../features/shop/controllers/order_controller.dart';
import '../../../features/shop/controllers/cart_controller.dart';
import '../../../features/personalization/controllers/address_controller.dart';
import '../../../features/shop/controllers/checkout_controller.dart';
import '../../../common/styles/spacing_styles.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/functions/helper_function.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.onPressed,
  });

  final String image;
  final String title;
  final String subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Initialize controllers only once
    _initializeControllers();

    final orderController = Get.find<OrderController>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: CustomSpacingStyle.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              /// Image
              Image(
                image: AssetImage(image),
                width: CustomHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: CustomSizes.spaceEtwSections),

              /// Title & SubTitle
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: CustomSizes.spaceBtwItems),
              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: CustomSizes.spaceEtwSections),

              /// Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _initializeControllers() {
    // Ensure controllers are initialized only once
    if (!Get.isRegistered<OrderController>()) {
      Get.put(OrderController());
    }
    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController());
    }
    if (!Get.isRegistered<AddressController>()) {
      Get.put(AddressController());
    }
    if (!Get.isRegistered<CheckoutController>()) {
      Get.put(CheckoutController());
    }
  }
}
