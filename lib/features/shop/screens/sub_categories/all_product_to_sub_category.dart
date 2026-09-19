import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/common/widgets/layouts/grid_layout.dart';
import 'package:qastlay/utils/constants/sizes.dart';
import 'package:qastlay/common/widgets/products/products_cart/product_cart_vertical.dart';
import 'package:qastlay/common/widgets/texts/section_heading.dart';
import 'package:qastlay/features/shop/models/home_view_model.dart';

class AllProductToSubCategory extends StatefulWidget {
  final int categoryId;

  const AllProductToSubCategory({super.key, required this.categoryId});

  @override
  _AllProductToSubCategoryState createState() => _AllProductToSubCategoryState();
}

class _AllProductToSubCategoryState extends State<AllProductToSubCategory> {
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products Category'),
        // title: Text('Products in Category ${widget.categoryId}'),
      ),
      body: FutureBuilder<void>(
        future: _fetchProductsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return Obx(() {
              if(controller.errorMessage.isNotEmpty) {
                return Center(child: Text(controller.errorMessage.value));
              }
              final products = controller.productFilteredModel.toList();
              return Padding(
                padding: const EdgeInsets.all(CustomSizes.defaultSpace),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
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
              );
            });
          }
        },
      ),
    );
  }
}