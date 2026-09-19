import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/products/products_cart/product_cart_vertical.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/home_view_model.dart';

class Search extends StatelessWidget {
  const Search({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find();
    final TextEditingController searchController = TextEditingController();

    // Debounce mechanism directly using Rx
    final _debounce = Rxn<Function>();

    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              TextFormField(
                controller: searchController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Iconsax.search_normal),
                  labelText: 'Search in Store',
                ),
                onChanged: (value) {
                  if (_debounce.value != null) {
                    _debounce.value?.call();
                  }
                  _debounce.value = () => controller.searchProduct(value);
                  Future.delayed(const Duration(milliseconds: 300), () {
                    if (_debounce.value != null) {
                      _debounce.value!();
                      _debounce.value = null;
                    }
                  });
                },
              ),
              SizedBox(height: CustomSizes.spaceBtwItems),
              Obx(() {
                if (controller.searchTerm.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'Enter Product Name.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                } else if (controller.productFilteredModel.isEmpty && !controller.loading.value) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No Products Found.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                } else if (controller.loading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  var filteredProducts = controller.getFilteredProducts(controller.searchTerm.value);
                  if (filteredProducts.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No matching products.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  } else {
                    return GridLayout(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return ProductCartVertical(
                          product: filteredProducts[index],
                        );
                      },
                    );
                  }
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}