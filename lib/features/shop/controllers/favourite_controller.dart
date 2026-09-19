// import 'dart:convert';
// import 'package:get/get.dart';
// import '../../../data/repositories/product/product_repository.dart';
// import '../../../utils/local_storage/storage_utility.dart';
// import '../../../utils/popups/loaders.dart';
// import '../models/product_model.dart';
//
// class FavouritesController extends GetxController {
//   static FavouritesController get instance => Get.find();
//
//   // Key for local storage
//   static const String _favoritesKey = 'favorites';
//
//   /// Variables
//   final favorites = <String, bool>{}.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     initFavorites();
//   }
//
//   // Method to initialize favorites by reading from storage
//   void initFavorites() {
//     try {
//       final json = TLocalStorage.instance().readData(_favoritesKey);
//       if (json != null) {
//         final storedFavorites = jsonDecode(json) as Map<String, dynamic>;
//         favorites.assignAll(
//           storedFavorites.map((key, value) => MapEntry(key, value as bool)),
//         );
//       }
//     } catch (e) {
//       print("Error initializing favorites: $e");
//     }
//   }
//
//   bool isFavourite(String productId) {
//     return favorites[productId] ?? false;
//   }
//
//   void toggleFavoriteProduct(String productId) {
//     if (!favorites.containsKey(productId)) {
//       favorites[productId] = true;
//       _showToast('Product has been added to the Wishlist.');
//     } else {
//       favorites.remove(productId);
//       _showToast('Product has been removed from the Wishlist.');
//     }
//     saveFavoritesToStorage();
//   }
//
//   void saveFavoritesToStorage() {
//     final encodedFavorites = json.encode(favorites);
//     TLocalStorage.instance().saveData(_favoritesKey, encodedFavorites);
//   }
//
//   Future<List<ProductModel>> fetchFavoriteProducts() async {
//     return await ProductRepository.instance
//         .getFavouriteProducts(favorites.keys.toList());
//   }
//
//   void _showToast(String message) {
//     TLoaders.customToast(message: message);
//   }
// }
//
