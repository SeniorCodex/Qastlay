import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/models/product_model.dart';
import 'package:qastlay/utils/exceptions/firebase_exceptions.dart';
import 'package:qastlay/utils/exceptions/format_exceptions.dart';
import 'package:qastlay/utils/exceptions/platform_exceptions.dart';
import '../../../features/shop/models/category_model.dart';

class ProductRepository extends GetxController {
  static ProductRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fetches all products from Firestore.
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final querySnapshot = await _db.collection("Products").get();
      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ProductModel.fromJson(data);
      }).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Saves a product to Firestore.
  Future<void> saveProduct(ProductModel product) async {
    try {
      await _db.collection("Products").doc(product.id.toString()).set(
          product.toJson());
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Updates a product in Firestore.
  Future<void> updateProduct(ProductModel product) async {
    try {
      await _db.collection("Products").doc(product.id.toString()).update(
          product.toJson());
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Removes a product from Firestore.
  Future<void> removeProduct(int productId) async {
    try {
      await _db.collection("Products").doc(productId.toString()).delete();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Fetches all categories from Firestore.
  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final querySnapshot = await _db.collection("Categories").get();
      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CategoryModel.fromJson(data);
      }).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Fetches products by category ID from Firestore.
  Future<List<ProductModel>> fetchProductsByCategoryId(
      String categoryId) async {
    try {
      print('Querying Firestore for products with categoryId: $categoryId');
      final querySnapshot = await _db
          .collection('Products')
          .where('categoryId', isEqualTo: categoryId)
          .get();

      print('Query snapshot received.');
      if (querySnapshot.docs.isNotEmpty) {
        print('Found ${querySnapshot.docs
            .length} products for categoryId: $categoryId');
        return querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return ProductModel.fromJson(data);
        }).toList();
      } else {
        print('No products found for categoryId: $categoryId');
        return [];
      }
    } on FirebaseException catch (e, stackTrace) {
      print('FirebaseException: ${e.message}, Stack trace: ${stackTrace
          .toString()}');
      throw TFirebaseException(e.code).message;
    } on FormatException catch (e, stackTrace) {
      print('FormatException: ${e.message}, Stack trace: ${stackTrace
          .toString()}');
      throw const TFormatException();
    } on PlatformException catch (e, stackTrace) {
      print('PlatformException: ${e.message}, Stack trace: ${stackTrace
          .toString()}');
      throw TPlatformException(e.code).message;
    } catch (e, stackTrace) {
      print('Unknown exception: ${e.toString()}, Stack trace: ${stackTrace
          .toString()}');
      throw 'Something went wrong. Please try again';
    }
  }

  // Fetches best-selling products from Firestore.
  Future<List<ProductModel>> fetchBestSellingProducts() async {
    try {
      // Query for products where 'isBestSelling' is true
      QuerySnapshot snapshot = await _db
          .collection(
          'Products') // Ensure the collection name matches your Firestore collection
          .where('isBestSelling',
          isEqualTo: true) // Should be true for best-selling products
          .get();

      // Map the query results to a list of ProductModel
      return snapshot.docs
          .map((doc) => ProductModel.fromDocumentSnapshot(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  // Fetches products by name from Firestore.
  Future<List<ProductModel>> searchProductsByName(String name) async {
    final searchTerm = name.toLowerCase(); // Convert search term to lowercase

    try {
      final result = await _db
          .collection('Products')
          .orderBy('name_lowercase') // Query using the lowercase field
          .startAt([searchTerm])
          .endAt([searchTerm + '\uf8ff'])
          .get();
      return result.docs
          .map((doc) => ProductModel.fromDocumentSnapshot(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Get Products based on the Query
  Future<List<ProductModel>> getFavouriteProducts(
      List<String> productIds) async {
    try {
      final snapshot = await _db.collection('Products').where(
      FieldPath.documentId, whereIn: productIds).get();
      return snapshot.docs.map((querySnapshot) =>
      ProductModel.fromDocumentSnapshot(querySnapshot)).toList();
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }


}