import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/models/product_model.dart';
import 'package:qastlay/data/repositories/product/product_repository.dart';
import 'package:qastlay/firestore_service.dart';
import 'package:qastlay/utils/popups/loaders.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'banner_model.dart';
import 'cart_model.dart';
import 'category_model.dart';

class HomeViewModel extends GetxController {
  final GlobalKey<FormState> installmentPlanFormKey = GlobalKey<FormState>();


  final RxInt selectedMonthPlan = 1.obs;
  final FirestoreService _firestoreService = FirestoreService();
  final ProductRepository _productRepository = ProductRepository.instance;

  // Observables and State Variables
  final ValueNotifier<bool> loading = ValueNotifier(false);
  var loading2 = false.obs;
  var errorMessage2 = ''.obs;

  final List<CategoryModel> _categoryModel = [];
  List<CategoryModel> get categoryModel => _categoryModel;

  final List<ProductModel> _productModel = [];
  List<ProductModel> get productModel => _productModel;

  final hideHeart = true.obs;
  final RxInt selectedCategoryId = 0.obs;

  final bestSellingProducts = <ProductModel>[].obs;

  final RxList<ProductModel> _productFilteredModel = <ProductModel>[].obs;
  RxList<ProductModel> get productFilteredModel => _productFilteredModel;

  final RxString _errorMessage = ''.obs;
  RxString get errorMessage => _errorMessage;

  final _searchTerm = ''.obs;
  RxString get searchTerm => _searchTerm;

  var cartItems = <CartItemModel>[].obs;
  var totalPrice = 0.0.obs;
  var totalQuantity = 0.obs;

  final RxInt selectedMothPlan = 1.obs;
  final RxString selectedMothName = ''.obs;
  final String _favoritesKey = 'favoriteItems';

  final banners = <BannerModel>[].obs;
  final carousalCurrentIndex = 0.obs;

  final Rx<ProductModel?> selectedProduct = Rx<ProductModel?>(null);

  HomeViewModel() {
    fetchBanners();
    fetchCategories();
    fetchProducts();
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    fetchCategories();
    fetchBestSellingProducts();
  }

  // Category & Products Management
  void setCategoryId(int id) {
    selectedCategoryId.value = id;
    filterProductsByCategory(id);
  }

  void filterProductsByCategory(int categoryId) {
    _productFilteredModel.clear();
    _productFilteredModel.addAll(
      _productModel.where((product) => product.categoryId == categoryId).toList(),
    );
  }

  Future<void> fetchProducts() async {
    if (loading.value) return;
    loading.value = true;
    _errorMessage.value = '';

    try {
      final products = await _productRepository.fetchProducts();
      if (products.isNotEmpty) {
        _productModel.clear();
        _productModel.addAll(products);
        filterProductsByCategory(selectedCategoryId.value);
      } else {
        throw Exception('No products found');
      }
    } catch (e) {
      _errorMessage.value = 'Unable to fetch products: $e';
      print('Error fetching products: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    if (loading.value) return;
    loading.value = true;
    _errorMessage.value = '';

    try {
      var categories = await _productRepository.fetchCategories();
      _categoryModel.clear();
      _categoryModel.addAll(categories);
    } catch (e) {
      _errorMessage.value = 'Unable to fetch categories: $e';
      print('Error fetching categories: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> fetchBestSellingProducts() async {
    try {
      final products = await _productRepository.fetchBestSellingProducts();
      bestSellingProducts.assignAll(products);
    } catch (e) {
      print('Error fetching best-selling products: $e');
    }
  }

  Future<void> fetchProductsByCategoryId(String categoryId) async {
    if (loading.value) return;
    loading.value = true;
    _errorMessage.value = '';

    try {
      final products = await _productRepository.fetchProductsByCategoryId(categoryId);
      _productFilteredModel.assignAll(products);
    } catch (e) {
      _errorMessage.value = 'Something went wrong. Please try again: $e';
      print('Error fetching products by category ID: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> searchProduct(String productName) async {
    searchTerm.value = productName;
    if (productName.isEmpty) return;

    try {
      loading.value = true;
      var products = await _productRepository.searchProductsByName(productName);
      productFilteredModel.assignAll(products);
    } catch (e) {
      print('Error fetching search product: $e');
    } finally {
      loading.value = false;
    }
  }

  List<ProductModel> getFilteredProducts(String query) {
    if (query.isEmpty) return [];
    return _productFilteredModel
        .where((product) => product.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // Cart-related properties and methods
  void updateQuantity(ProductModel product, int quantity) {
    var index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      if (quantity > 0) {
        // Update the quantity if it is greater than 0
        cartItems[index].quantity = quantity;
        // update();
      } else {
        // Remove the product from the cart if the quantity is 0
        cartItems.removeAt(index);
        TLoaders.warningSnackBar(
          title: 'Removed from Cart',
          message: '${product.name} has been removed from your cart.',
        );
      }
      // Update the total price and quantity
      updateTotalPriceAndQuantity();
      cartItems.refresh();
      update();
    }
  }

  void removeFromCart(ProductModel product) {
    cartItems.removeWhere((item) => item.product.id == product.id);
    updateTotalPriceAndQuantity();
    cartItems.refresh();
    update();
  }

  void addToCart(ProductModel product) {
    if (product.quantity == 0) {
      TLoaders.warningSnackBar(
        title: 'Cannot Add to Cart',
        message: 'You cannot add a product with quantity 0 to the cart.',
      );
      return;
    }

    bool categoryExists = cartItems.any((item) => item.product.categoryId == product.categoryId);

    if (categoryExists) {
      TLoaders.warningSnackBar(
        title: 'Item Exists',
        message: 'You can only add one item per category to the cart.',
      );
    } else if (cartItems.length >= 3) {
      TLoaders.warningSnackBar(
        title: 'Cart Limit Reached',
        message: 'You have reached the maximum number of different items allowed in the cart.',
      );
    } else {
      cartItems.add(CartItemModel(product: product, quantity: 1));
      updateTotalPriceAndQuantity();
      TLoaders.successSnackBar(
        title: 'Added to Cart!',
        message: '${product.name} added to your cart!',
      );
    }
  }

  void updateTotalPriceAndQuantity() {
    double price = 0.0;
    int quantity = 0;

    for (var item in cartItems) {
      price += item.product.price * item.quantity;
      quantity += item.quantity;
    }

    totalPrice.value = price;
    totalQuantity.value = quantity;
  }

  bool canProceedToCheckout() {
    return cartItems.length > 0 && cartItems.length <= 3;
  }  // Favorite Management

  List<ProductModel> productsModel = [];
  final RxList<ProductModel> favoriteItems = <ProductModel>[].obs;



  void addToFavorite(ProductModel product) {
    if (!favoriteItems.contains(product)) {
      favoriteItems.add(product);
    }
  }

  void removeFromFavorite(ProductModel product) {
    favoriteItems.remove(product);
  }

  bool isFavorite(ProductModel product) {
    return favoriteItems.contains(product);
  }


  void selectProduct(ProductModel product) {
    selectedProduct.value = product;
  }

  // Installment Data
  List<List<String>> getInstallmentData(ProductModel product) {
    final double totalPrice = product.price;
    return [
      ['3 Month', 'SDG ${(totalPrice / 3).toStringAsFixed(2)}'],
      ['6 Month', 'SDG ${(totalPrice / 6).toStringAsFixed(2)}'],
      ['9 Month', 'SDG ${(totalPrice / 9).toStringAsFixed(2)}'],
      ['12 Month', 'SDG ${(totalPrice / 12).toStringAsFixed(2)}'],
      ['18 Month', 'SDG ${(totalPrice / 18).toStringAsFixed(2)}'],
    ];
  }

  // Banner Management
  Future<void> fetchBanners() async {
    try {
      final fetchedBanners = await _firestoreService.fetchBanners();
      banners.assignAll(fetchedBanners);
    } catch (e) {
      print("Error fetching banners: $e");
    }
  }

  void updatePageIndicator(int index) {
    carousalCurrentIndex.value = index;
  }

  // Plan Management
  void updateMonthName() {
    selectedMothName.value = '${selectedMothPlan.value} Month';
  }

  void updatePlan(int? month) {
    if (month == null) {
      selectedMothPlan.value = 1;
      selectedMothName.value = '';
    } else {
      selectedMothPlan.value = month;
      selectedMothName.value = '$month Months';
      updateMonthName();
    }
  }
  final RxDouble monthlyInstallment = 0.0.obs;

  // void updatePlan(int months) {
  //   selectedMothPlan.value = months;
  //   selectedMothName.value = '$months Months';
  // }

  void calculateMonthlyInstallment() {
    if (selectedMothPlan.value > 0) {
      monthlyInstallment.value = totalPrice.value / selectedMothPlan.value;
    } else {
      monthlyInstallment.value = 0.0;
    }
  }
  RxDouble get totalPriceAfterInstallment =>
      (totalPrice / selectedMothPlan.value).obs;
  void clearData() {
    clearCart();
    selectedMothPlan.value = 0;
    selectedMothName.value = '';
    // selectedMothName.value = '';
    totalPrice.value = 0.0;
    totalPriceAfterInstallment.value = 0.0;
  }

  void clearCart() {
    cartItems.clear();
    totalPrice.value = 0.0;
    totalPriceAfterInstallment.value = 0.0;
  }


  @override
  void dispose() {
    clearData();
    super.dispose();
  }
}


