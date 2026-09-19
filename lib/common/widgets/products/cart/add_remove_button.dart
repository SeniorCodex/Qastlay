import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/features/shop/models/product_model.dart';
import '../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/functions/helper_function.dart';
import '../../../../features/shop/models/home_view_model.dart';
import '../../../../utils/popups/loaders.dart';

class AddRemoveButton extends StatelessWidget {
  const AddRemoveButton({super.key, required this.productModel});
  final ProductModel productModel;

  static final cartController = Get.find<HomeViewModel>();

  @override
  Widget build(BuildContext context) {
    // Wrapping the entire Row with Obx
    return Obx(() {
      var cartItem = cartController.cartItems
          .firstWhereOrNull((item) => item.product.id == productModel.id);
      int displayQuantity = cartItem?.quantity ?? 0;
      int productQuantity = productModel.quantity ?? 0;

      // If displayQuantity becomes 0 or productQuantity is 0, remove the item from the cart
      if ((displayQuantity == 0 || productQuantity == 0) && cartItem != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          cartController.removeFromCart(productModel);
        });
      }

      return Row(
        children: [
          // Remove button
          CircularIcon(
            icon: Iconsax.minus,
            width: 32,
            height: 32,
            size: CustomSizes.md,
            color: CustomHelperFunctions.isDarkMode(context)
                ? CustomColors.white
                : CustomColors.black,
            backgroundColor: CustomHelperFunctions.isDarkMode(context)
                ? CustomColors.darkerGrey
                : CustomColors.light,
            onPressed: () {
              if (cartItem != null) {
                int newQuantity = cartItem.quantity > 1 ? cartItem.quantity - 1 : 0;
                cartController.updateQuantity(productModel, newQuantity);
              }
            },
          ),
          const SizedBox(width: CustomSizes.spaceBtwItems),
          // Quantity display
          Text(
            '$displayQuantity',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(width: CustomSizes.spaceBtwItems),
          // Add button
          CircularIcon(
            icon: Iconsax.add,
            width: 32,
            height: 32,
            size: CustomSizes.md,
            color: CustomColors.white,
            backgroundColor: CustomColors.primary,
            onPressed: () {
              cartController.addToCart(productModel);
            },
          ),
        ],
      );
    });
  }
}