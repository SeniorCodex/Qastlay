import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/features/shop/models/product_model.dart';
import '../../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/functions/helper_function.dart';
import '../../../../../../utils/popups/loaders.dart';
import '../../../../models/home_view_model.dart';

class BottomAddToCard extends StatelessWidget {
  const BottomAddToCard({super.key, required this.product});
  static final cartController = Get.find<HomeViewModel>();
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: CustomSizes.defaultSpace,
          vertical: CustomSizes.defaultSpace / 2),
      decoration: BoxDecoration(
        color: dark ? CustomColors.darkerGrey : CustomColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(CustomSizes.cardRadiusLg),
          topRight: Radius.circular(CustomSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GetBuilder(
            init: HomeViewModel(),
            builder: (ctrl) {
              return  Row(
                children: [
                  // const Icon(Iconsax.add)
                  const SizedBox(width: 5),
                  Text('Add to Cart',style:Theme.of(context).textTheme.headlineSmall,),
                ]);
              //   Row(
              //   children: [
              //      CircularIcon(
              //       icon: Iconsax.minus,
              //       backgroundColor: CustomColors.darkGrey,
              //       width: 40,
              //       height: 40,
              //       color: CustomColors.white,
              //       onPressed: () {
              //         if (product.quantity > 1) {
              //           product.quantity--; // Decrease quantity
              //           cartController.addToCart(product); // Add to cart
              //         } else {
              //           cartController.removeFromCart(product); // Remove from cart
              //         }
              //       },
              //     ),
              //     const SizedBox(width: CustomSizes.spaceBtwItems),
              //     Text('${product.quantity}',
              //         style: Theme.of(context).textTheme.titleSmall),
              //     const SizedBox(width: CustomSizes.spaceBtwItems),
              //     CircularIcon(
              //       icon: Iconsax.add,
              //       backgroundColor: CustomColors.black,
              //       width: 40,
              //       height: 40,
              //       color: CustomColors.white,
              //       onPressed: () {
              //         product.quantity++; // Increase quantity
              //         cartController.addToCart(product);
              //       },
              //     ),
              //   ],
              // );
            },
          ),
          ElevatedButton(

            onPressed: () {
              cartController.addToCart(product); // Add to cart
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(CustomSizes.md),
              backgroundColor: CustomColors.black,
              side: const BorderSide(color: CustomColors.black,),
            ),

            child: const Row(
              children: [
                Icon(Iconsax.shopping_cart),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
