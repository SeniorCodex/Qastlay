import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/screens/products/product_details/widgets/bottom_add_to_card_widget.dart';
import 'package:qastlay/features/shop/screens/products/product_details/widgets/custom_table.dart';
import 'package:qastlay/features/shop/screens/products/product_details/widgets/product_image_slider.dart';
import 'package:qastlay/features/shop/screens/products/product_details/widgets/product_meta_data.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/functions/helper_function.dart';
import 'package:readmore/readmore.dart';
import '../../../models/home_view_model.dart';
import '../../../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    super.key,
     required this.product,
  });
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();
    final dark = CustomHelperFunctions.isDarkMode(context);

    // final ProductModel product = controller.productModel[index];
    controller.selectProduct(product); // Ensure selected product is updated

    return Scaffold(
      bottomNavigationBar: BottomAddToCard(
        product: product,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Product Image
            ProductImageSlider(product: product),
            Padding(
              padding: const EdgeInsets.only(
                left: CustomSizes.defaultSpace,
                right: CustomSizes.defaultSpace,
                bottom: CustomSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  ProductMetaData(product: product),
                  const SizedBox(height: CustomSizes.spaceEtwSections),

                  const SectionHeading(
                    title: 'Choose the installment plan',
                    showActionButton: false,
                  ),
                  const SizedBox(height: CustomSizes.spaceBtwItems),

                  Obx(() {
                    final product = controller.selectedProduct.value;
                    if (product == null) {
                      return const Center(child: Text('No product selected'));
                    }
                    final installmentData = controller.getInstallmentData(product);
                    return DataTableWidget(
                      columnHeaders: const ['Month', 'Total Price'],
                      rowData: installmentData,
                    );
                  }),

                  const SizedBox(height: CustomSizes.spaceEtwSections),
                  const SectionHeading(
                    title: 'Description',
                    showActionButton: false,
                  ),
                  const SizedBox(height: CustomSizes.spaceBtwItems),
                  ReadMoreText(
                    product.description,
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: ' Show more',
                    trimExpandedText: '  Less',
                    moreStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: CustomSizes.spaceEtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}