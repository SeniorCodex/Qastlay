import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/products/products_cart/product_cart_vertical.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/home_view_model.dart';

class AllPopularProduct extends StatelessWidget {
  const AllPopularProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeViewModel>();
    final categoryId = controller.selectedCategoryId.value;

    return Scaffold(
        appBar: const CustomAppbar(
          title: Text('Popular Products'),
          showBackArrow: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(CustomSizes.defaultSpace),
            child: Obx(() {
              return GridLayout(
                itemCount: controller.bestSellingProducts.length,
                itemBuilder: (context, index) {
                  return ProductCartVertical(
                    product: controller.bestSellingProducts[index],
                  );
                },
              );
            }),
          ),
        )
    );
  }
}
