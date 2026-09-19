// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qastlay/utils/constants/colors.dart';
// import 'package:qastlay/utils/functions/helper_function.dart';
//
// class Test extends StatelessWidget {
//   const Test({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         color: CustomHelperFunctions.isDarkMode(Get.context!) ? CustomColors.dark : CustomColors.white,
//         width: double.infinity,
//         height: double.infinity,
//         child: const Column(
//           children: [
//             // const SizedBox(height: 50), // Adjust the spacing as needed
//             // AnimationLoaderWidget(text: text, animation: animation),
//           ],
//         ),
//       ),
//     );
//   }
// }
// @override
// void onInit() {
//   super.onInit();
//   _productModel.addAll(TDummyData.products);
// }
//
// final hideHeart = true.obs;
// RxInt selectedCategoryId = 0.obs;
//
// void setCategoryId(int id) {
//   selectedCategoryId.value = id;
//   filterProductsByCategory(id); // Filter products when a category is selected
// }
//
// final ValueNotifier<bool> _loading = ValueNotifier(false);
// ValueNotifier<bool> get loading => _loading;
//
// final List<CategoryModel> _categoryModel = [];
// List<CategoryModel> get categoryModel => _categoryModel;
//
// final List<ProductModel> _productModel = [];
// List<ProductModel> get productModel => _productModel;
//
// final RxList<ProductModel> _productFilteredModel = <ProductModel>[].obs;
// List<ProductModel> get productFilteredModel => _productFilteredModel;
//
// final RxString _searchTerm = ''.obs;
// String get searchTerm => _searchTerm.value;
//
// void filterProductsByCategory(int categoryId) {
//   _productFilteredModel.clear();
//   _productFilteredModel.addAll(
//       _productModel.where((product) => product.categoryId == categoryId.toString()).toSet().toList()
//   );
// }
//
// void searchProduct(String productName) {
//   _searchTerm.value = productName;
//   if (productName.isEmpty) {
//     int currentCategoryId = selectedCategoryId.value;
//     filterProductsByCategory(currentCategoryId);
//     return;
//   }
//
//   _productFilteredModel.clear();
//   final searchResults = _productModel.where((product) =>
//       product.name.toLowerCase().contains(productName.toLowerCase())).toSet().toList();
//   _productFilteredModel.addAll(searchResults);
// }
//
// void getBestSellingProducts() async {
//   await Future.delayed(const Duration(seconds: 2)); // Simulate delay
//   _productModel.addAll(TDummyData.products);
//   filterProductsByCategory(selectedCategoryId.value); // Filter with the current category
//   update();
// }
//
//
// void getCategory() async {
//   _loading.value = true;
//   await Future.delayed(const Duration(seconds: 2)); // Simulate delay
//   _categoryModel.addAll(TDummyData.categories);
//   _loading.value = false;
//   update();
// }
