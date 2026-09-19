import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/common/widgets/appbar/appbar.dart';
import 'package:qastlay/features/shop/models/home_view_model.dart';
import 'package:qastlay/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:qastlay/utils/constants/sizes.dart';
import '../../../../data/repositories/order/order_repository.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/popups/loaders.dart';
import '../../../personalization/controllers/address_controller.dart';
import '../../controllers/bank_account_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/checkout_controller.dart';
import '../../controllers/order_controller.dart';
import '../checkout/checkout.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // Static initialization for controllers
  static void initializeControllers() {
    Get.put(CartController());
    Get.put(AddressController());
    Get.put(CheckoutController());
    Get.put(OrderController());
    Get.put(BankAccountController());
    Get.put(OrderRepository());
  }

  @override
  Widget build(BuildContext context) {
    // Initialize controllers if not already done
    if (!Get.isRegistered<CartController>()) {
      initializeControllers();
    }

    final cartController = Get.find<HomeViewModel>();

    return Scaffold(
      appBar: CustomAppbar(
        showBackArrow: true,
        automaticallyImplyLeading: true,
        title: Text(
          'Cart',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(CustomSizes.defaultSpace),
        child: Obx(() {
          return cartController.cartItems.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Iconsax.shopping_cart, size: 60, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'No items in your cart!',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Get.off(() => const NavigationMenu()),
                  child: const Text(
                    "Let's fill it",
                    style: TextStyle(color: CustomColors.primary),
                  ),
                ),
              ],
            ),
          )
              : const CartItems();
        }),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(CustomSizes.defaultSpace),
        child: Obx(() {
          return ElevatedButton(
            onPressed: () async {
              if (cartController.cartItems.isEmpty) {
                TLoaders.warningSnackBar(
                  title: 'Empty Cart',
                  message: 'Please fill the cart with items.',
                );
                await Future.delayed(const Duration(seconds: 2));
                Get.offAll(() => const NavigationMenu());
              } else if (cartController.cartItems.length > 3) {
                TLoaders.warningSnackBar(
                  title: 'Cart Limit Reached',
                  message: 'You have more than 3 different items in your cart.',
                  snackPosition: SnackPosition.TOP,
                );
              } else {
                Get.to(() => const CheckoutScreen());
              }
            },
            child: Text(
              // Ensure correct access to total price
              'Checkout SDG ${cartController.totalPrice.value.toStringAsFixed(2)}',
            ),
          );
        }),
      ),
    );
  }
}
