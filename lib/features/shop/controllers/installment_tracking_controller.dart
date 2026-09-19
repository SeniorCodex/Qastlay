// import 'package:get/get.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../models/installment_tracking_model.dart';
//
// class InstallmentTrackingController extends GetxController {
//   final RxList<InstallmentTrackingModel> installmentTracking = <InstallmentTrackingModel>[].obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _listenToInstallmentUpdates();
//   }
//
//   void _listenToInstallmentUpdates() {
//     FirebaseFirestore.instance.collection('installmentTracking').snapshots().listen((QuerySnapshot snapshot) {
//       installmentTracking.assignAll(
//         snapshot.docs.map((doc) => InstallmentTrackingModel.fromJson(doc.id, doc.data() as Map<String, dynamic>)).toList(),
//       );
//     });
//   }
//
//   void updateTrackingScreen() {
//     installmentTracking.refresh(); // This will update the UI
//   }
// }