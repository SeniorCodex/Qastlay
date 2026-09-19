import 'package:cloud_firestore/cloud_firestore.dart';
import '../features/shop/models/banner_model.dart';
import '../features/shop/models/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Fetch banners from Firestore
  Future<List<BannerModel>> fetchBanners() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('Banners').get();
      return snapshot.docs.map((doc) => BannerModel.fromFirestore(doc.data() as Map<String, dynamic>)).toList();
    } catch (e) {
      print("Error fetching banners: $e");
      rethrow;
    }
  }

  /// Add banner to Firestore
  Future<void> addBanner(BannerModel banner) async {
    try {
      await _firestore.collection('Banners').add(banner.toFirestore());
    } catch (e) {
      print("Error adding banner: $e");
      rethrow;
    }
  }


  /// Fetch all products from Firestore
  Future<List<ProductModel>> fetchProducts() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('Products').get(); // Ensure 'Products' matches Firestore collection name
      return snapshot.docs.map((doc) => ProductModel.fromJson(doc.data() as Map<String, dynamic>)).toList();
    } catch (e) {
      print("Error fetching products: $e");
      rethrow;
    }
  }

  /// Fetch products by category from Firestore
  Future<List<ProductModel>> fetchProductsByCategory(String categoryId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('Products')
          .where('categoryId', isEqualTo: categoryId)
          .get();
      return snapshot.docs.map((doc) => ProductModel.fromJson(doc.data() as Map<String, dynamic>)).toList();
    } catch (e) {
      print("Error fetching products by category: $e");
      rethrow;
    }
  }

  // Future<List<ProductModel>> searchProductsByName(String name) async {
  //   try {
  //     var querySnapshot = await _firestore
  //         .collection('products')
  //         .where('name', isGreaterThanOrEqualTo: name)
  //         .where('name', isLessThanOrEqualTo: name + '\uf8ff')
  //         .get();
  //
  //     return querySnapshot.docs
  //         .map((doc) => ProductModel.fromFirestore(doc))
  //         .toList();
  //   } catch (e) {
  //     print('Error searching products: $e');
  //     return [];
  //   }
  // }
  //
  // /// Fetch categories from Firestore
  // Future<List<CategoryModel>> fetchCategories() async {
  //   try {
  //     final querySnapshot = await _firestore.collection("Categories").get();
  //     return querySnapshot.docs
  //         .map((doc) => CategoryModel.fromJson(doc.data() as Map<String, dynamic>))
  //         .toList();
  //   } on FirebaseException catch (e) {
  //     throw TFirebaseException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const TFormatException();
  //   } on PlatformException catch (e) {
  //     throw TPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'Something went wrong. Please try again';
  //   }
  // }

}