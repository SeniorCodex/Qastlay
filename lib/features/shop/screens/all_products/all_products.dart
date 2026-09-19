import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/sortable/sortable_products.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/home_view_model.dart';


class AllProducts extends StatelessWidget {
  const AllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();

    return Scaffold(
      appBar: const CustomAppbar(
        title: Text('Popular Products'),
        showBackArrow: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(CustomSizes.defaultSpace),
        child: Obx(() {  // Observe changes to filtered products
          final products = controller.productFilteredModel;
          return SortableProducts(categoryId: controller.selectedCategoryId.value);
        }),
      ),
    );
  }
}