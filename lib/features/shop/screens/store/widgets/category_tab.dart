import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/common/widgets/layouts/grid_layout.dart';
import 'package:qastlay/common/widgets/products/products_cart/product_cart_vertical.dart';
import 'package:qastlay/common/widgets/texts/section_heading.dart';
import 'package:qastlay/utils/constants/sizes.dart';
import 'package:qastlay/features/shop/models/home_view_model.dart';
import '../../sub_categories/all_product_to_sub_category.dart';

class CategoryTab extends StatefulWidget {
  final int categoryId;

  const CategoryTab({super.key, required this.categoryId});

  @override
  _CategoryTabState createState() => _CategoryTabState();
}
class _CategoryTabState extends State<CategoryTab> {
  late Future<void> _fetchProductsFuture;

  @override
  void initState() {
    super.initState();
    _fetchProductsFuture = _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    final HomeViewModel controller = Get.find<HomeViewModel>();
    await controller.fetchProductsByCategoryId(widget.categoryId.toString());
  }

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();

    return FutureBuilder<void>(
      future: _fetchProductsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else {
          return Obx(() {
            final products = controller.productFilteredModel;
            return ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.all(CustomSizes.defaultSpace),
                  child: Column(
                    children: [
                      SectionHeading(
                        title: 'You might like',
                        showActionButton: true,
                        onPressed: () {
                          // Navigate to AllProductToSubCategory with the correct categoryId
                          Get.to(() => AllProductToSubCategory(
                            categoryId: widget.categoryId,
                          ));
                        },
                      ),
                      const SizedBox(height: CustomSizes.spaceBtwItems),
                      products.isNotEmpty
                          ? GridLayout(
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return ProductCartVertical(product: products[index]);
                        },
                      )
                          : const Center(child: Text('No products available for this category')),
                    ],
                  ),
                ),
              ],
            );
          });
        }
      },
    );
  }
}