import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/common/widgets/products/products_cart/product_cart_vertical.dart';
import 'package:qastlay/features/shop/models/home_view_model.dart';
import 'package:qastlay/common/widgets/layouts/grid_layout.dart';
import 'package:qastlay/features/shop/models/product_model.dart';

class SortableProducts extends StatelessWidget {
  final int categoryId;

  const SortableProducts({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();

    return FutureBuilder<void>(
      future: controller.fetchProductsByCategoryId(categoryId.toString()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else {
          return Obx(() {
            final List<ProductModel> filteredProducts = controller.productFilteredModel;

            if (filteredProducts.isEmpty) {
              return const Center(
                child: Text('No products available for this category'),
              );
            }

            return GridLayout(
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                return ProductCartVertical(product: filteredProducts[index]);
              },
            );
          });
        }
      },
    );
  }
}