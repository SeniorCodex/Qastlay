import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../../common/widgets/custom_shapes/curved_edgets/curved_edges_widget.dart';
import '../../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/functions/helper_function.dart';
import '../../../../../../utils/popups/loaders.dart';
import '../../../../models/home_view_model.dart';
import '../../../../models/product_model.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({
    super.key, required this.product,

  });

  final ProductModel product; //
  static final wishlistController = Get.find<HomeViewModel>();

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);
    final controller = Get.find<HomeViewModel>(); // Get the controller

    return CurvedEdgesWidget(
      child: Container(
        color: dark ? CustomColors.darkerGrey : CustomColors.light,
        child: Stack(
          children: [
            SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(CustomSizes.productImageRadius * 3.3),
                child: Center(
                  child: Image.network(
                    product.image,
                  ),
                ),
              ),
            ),
            CustomAppbar(
              showBackArrow: true,
              actions: [
                Obx(
                      () => CircularIcon(
                    color: controller.isFavorite(product)
                        ? Colors.red
                        : Colors.grey,
                    onPressed: () {
                      // var product = controller.productModel[index];

                      // Use the correct methods for adding/removing favorites
                      if (controller.isFavorite(product)) {
                        controller.removeFromFavorite(product);
                        TLoaders.warningSnackBar(
                            title: 'Remove from Favorite Items!',
                            message: '${product.name} remove from your Favorite Items!');
                      } else {
                        controller.addToFavorite(product);
                        TLoaders.successSnackBar(
                            title: 'Added to Favorite Items!',
                            message: '${product.name} added to your Favorite Items!');

                      }
                    },
                    icon: controller.isFavorite(product)
                        ? Iconsax.heart5
                        : Iconsax.heart,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
