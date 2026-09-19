import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/common/widgets/appbar/appbar.dart';
import 'package:qastlay/common/widgets/layouts/grid_layout.dart';
import 'package:qastlay/common/widgets/products/products_cart/product_cart_vertical.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/home_view_model.dart';



class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();

    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Favourite',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(CustomSizes.defaultSpace),
        child: Obx(
              () => controller.favoriteItems.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Iconsax.heart, size: 60, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(
                      'No items in your favourite!',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        // This should navigate to the NavigationMenu screen
                        Get.to(() => const NavigationMenu());
                      },
                      child: const Text(
                        "Let's fill it",
                        style: TextStyle(color: CustomColors.primary),
                      ),
                    ),
                  ],
                )
            //     Text(
            //   'No items in your favourite!',
            //   style: Theme.of(context).textTheme.bodyMedium,
            // ),
          )
              : GridLayout(
            itemCount: controller.favoriteItems.length,
            itemBuilder: (context, index) {
              final product = controller.favoriteItems[index];
              return ProductCartVertical(
                product: product,
              );
            },
          ),
        ),
      ),
    );
  }
}
