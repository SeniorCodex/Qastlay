import 'package:flutter/material.dart';
import 'package:qastlay/utils/functions/helper_function.dart';
import '../../../../features/shop/models/home_view_model.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../features/shop/screens/products/product_details/product_detail.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/popups/loaders.dart';
import '../../../styles/shadows.dart';
import '../../custom_shapes/container/rounded_container.dart';
import '../../icons/circular_icon.dart';
import '../../images/rounded_image.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import '../../texts/product_price_text.dart';
import '../../texts/product_title_text.dart';

class ProductCartVertical extends StatelessWidget {
  // final int index;
  final ProductModel product;
  static final cartController = Get.find<HomeViewModel>();

  const ProductCartVertical({
    super.key,
    required this.product,
  });


  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return GetBuilder<HomeViewModel>(
      builder: (controller) => GestureDetector(
        onTap: () => Get.to(() => ProductDetailScreen(product: product,)),
        child: Container(
          width: 180,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            boxShadow: [ShadowStyle.verticalProductShadow],
            borderRadius: BorderRadius.circular(CustomSizes.productImageRadius),
            color: dark ? CustomColors.darkerGrey : CustomColors.white,
          ),
          child: Column(
            children: [
              /// Thumbnail, Wishlist Button, Discount Tag
              RoundedContainer(
                height: 160,
                padding: const EdgeInsets.all(CustomSizes.md),
                backgroundColor: dark ? CustomColors.dark : CustomColors.light,
                child: Stack(
                  children: [
                    /// Image
                    Center(
                      child: RoundedImage(
                        imageUrl: product.image,
                        applyImageRadius: true,
                      ),
                    ),

                    /// Favourite Icon Button
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Obx(
                            () => CircularIcon(
                          color: controller.favoriteItems.contains(product)
                              ? Colors.red
                              : Colors.grey,
                          onPressed: () {
                            if (controller.favoriteItems.contains(product)) {
                              controller.removeFromFavorite(product);
                              TLoaders.warningSnackBar(
                                  title: 'Remove from Favorite Items!',
                                  message:
                                  '${product.name} remove from your Favorite Items!');
                            } else {
                              controller.addToFavorite(product);
                              TLoaders.successSnackBar(
                                  title: 'Added to Favorite Items!',
                                  message:
                                  '${product
                                      .name} added to your Favorite Items!');
                            }
                          },
                          icon: controller.favoriteItems.contains(product)
                              ? Iconsax.heart5
                              : Iconsax.heart,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: CustomSizes.spaceBtwItems / 2),

              /// Product Details
              Padding(
                padding: const EdgeInsets.only(left: CustomSizes.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductTitleText(
                      title: product.name,
                      smallSize: true,
                    ),
                    const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                    Row(
                      children: [
                        Text(
                          product.brand,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        const SizedBox(width: CustomSizes.sm),
                        const Icon(
                          Iconsax.verify5,
                          color: CustomColors.primary,
                          size: CustomSizes.iconXs,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: CustomSizes.sm),
                    child: ProductPriceText(
                      price: product.price.toString(),
                      isLarge: true,
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: CustomColors.dark,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(CustomSizes.cardRadiusMd),
                        bottomRight:
                        Radius.circular(CustomSizes.productImageRadius),
                      ),
                    ),
                    child: SizedBox(
                      width: CustomSizes.iconLg * 1.2,
                      height: CustomSizes.iconLg * 1.2,
                      child: IconButton(
                        icon: const Icon(Iconsax.shopping_cart),
                        color: CustomColors.white,
                        onPressed: () {
                          cartController.addToCart(product);
                        },
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
