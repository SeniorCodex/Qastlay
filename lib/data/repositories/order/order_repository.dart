import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../features/shop/models/oders_model.dart';
import '../authentication/repositories_authentication.dart';

class OrderRepository extends GetxController {
  static OrderRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;

  /// Get all orders related to the current user
  Future<List<OrdersModel>> fetchUserOrders() async {
    try {
      final userId = AuthenticationRepository.instance.authUser!.uid;

      if (userId.isEmpty) throw 'Unable to find user information. Try again in a few minutes.';

      final result = await _db.collection('Users').doc(userId).collection('Orders').get();

      return result.docs.map((documentSnapshot) => OrdersModel.fromSnapshot(documentSnapshot)).toList();
    } catch (e) {
      throw 'Something went wrong while fetching Order Information. Try again later: $e';
    }
  }

  /// Store a new user order and return the order ID
  Future<String> saveOrder(OrdersModel order, String userId) async {
    try {
      DocumentReference docRef = await _db.collection('Users').doc(userId).collection('Orders').add(order.toJson());
      return docRef.id; // Return the generated document ID
    } catch (e) {
      throw 'Something went wrong while saving Order Information. Try again later: $e';
    }
  }
}
