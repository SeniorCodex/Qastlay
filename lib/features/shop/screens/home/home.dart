import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:qastlay/features/shop/screens/home/widgets/home_categories.dart';
import 'package:qastlay/features/shop/screens/home/widgets/promo_slider.dart';
import '../../../../common/widgets/custom_shapes/container/primary_header_container.dart';
import '../../../../common/widgets/custom_shapes/container/search_container.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/products/products_cart/product_cart_vertical.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/home_view_model.dart';
import '../all_products/all_popular_product.dart';
import '../search/search.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.put(HomeViewModel());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header area
            PrimaryHeaderContainer(
              child: Column(
                children: [
                  // AppBar
                  const CustomHomeAppbar(),
                  const SizedBox(height: CustomSizes.spaceEtwSections),

                  // Search bar
                  SearchContainer(
                    text: 'Search in Store',
                    onTap: () { Get.to(() => const Search()); },
                  ),
                  const SizedBox(height: CustomSizes.spaceEtwSections),

                  // Categories heading
                  const Padding(
                    padding: EdgeInsets.only(left: CustomSizes.defaultSpace),
                    child: Column(
                      children: [
                        SectionHeading(
                          title: 'Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        SizedBox(height: CustomSizes.spaceBtwItems),
                      ],
                    ),
                  ),

                  // Categories
                  const HomeCategories(),
                  const SizedBox(height: CustomSizes.spaceEtwSections),
                ],
              ),
            ),

            // Main content area with padding
            Padding(
              padding: const EdgeInsets.all(CustomSizes.defaultSpace),
              child: Column(
                children: [
                  // Promo slider
                  Obx(() {
                    if (controller.banners.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    } else {
                      return PromoSlider(banners: controller.banners);
                    }
                  }),
                  const SizedBox(height: CustomSizes.spaceEtwSections),

                  // Popular products heading
                  SectionHeading(
                    title: 'Popular Products',
                    onPressed: () => Get.to(() => const AllPopularProduct()),
                  ),
                  const SizedBox(height: CustomSizes.spaceBtwItems),

                  // Popular products grid
                  Obx(() {
                    if (controller.bestSellingProducts.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    } else {
                      return GridLayout(
                        itemCount: controller.bestSellingProducts.length - 3,
                        itemBuilder: (context, index) {
                          return ProductCartVertical(
                            product: controller.bestSellingProducts[index],
                          );
                        },
                      );
                    }
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}