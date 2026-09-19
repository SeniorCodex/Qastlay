import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../common/widgets/image_text_widgets/vertical_image_text.dart';
import '../../../models/home_view_model.dart';
import '../../sub_categories/all_product_to_sub_category.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel controller = Get.find<HomeViewModel>();

    return SizedBox(
      height: 100,
      child: Obx(() {
        // Only update if loading or error changes
        if (controller.loading2.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage2.isNotEmpty) {
          return Center(child: Text(controller.errorMessage2.value));
        }

        return ListView.builder(
          shrinkWrap: true,
          itemCount: controller.categoryModel.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final category = controller.categoryModel[index];

            return VerticalImageText(
              source: ImageSource2.network,
              title: category.name,
              image: category.image,
              onTap: () {
                Get.to(() => AllProductToSubCategory(
                  categoryId: category.categoryId,
                ));
              },
            );
          },
        );
      }),
    );
  }
}
