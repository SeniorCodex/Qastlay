import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../features/personalization/models/address_model.dart';
import '../authentication/repositories_authentication.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();
  final _db = FirebaseFirestore.instance;

  Future<List<AddressModel>> fetchUserAddresses() async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      if (userId == null || userId.isEmpty) throw 'User not authenticated. Please try again.';

      final addressSnapshot = await _db.collection('Users').doc(userId).collection('Addresses').get();
      return addressSnapshot.docs.map((doc) => AddressModel.fromDocumentSnapshot(doc)).toList();
    } catch (e) {
      throw 'Could not fetch addresses: $e';
    }
  }

  Future<void> updateSelectedField(String addressId, bool selected) async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      if (userId == null || userId.isEmpty) throw 'User not authenticated. Please try again.';

      await _db.collection('Users').doc(userId).collection('Addresses').doc(addressId).update({'SelectedAddress': selected});
    } catch (e) {
      throw 'Could not update address selection: $e';
    }
  }

  Future<String> addAddress(AddressModel address) async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      if (userId == null || userId.isEmpty) throw 'User not authenticated. Please try again.';

      final addressRef = await _db.collection('Users').doc(userId).collection('Addresses').add(address.toJson());
      return addressRef.id;
    } catch (e) {
      throw 'Could not save address: $e';
    }
  }
}