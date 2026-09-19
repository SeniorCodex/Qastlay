import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/repositories/authentication/repositories_authentication.dart';
import '../../personalization/screens/notifications/AppNotification.dart';

class NotificationController extends GetxController {
  final _notifications = <AppNotification>[].obs;

  List<AppNotification> get notifications => _notifications;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? userId = AuthenticationRepository.instance.authUser?.uid;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      _listenToNotificationChanges(); // Listen for notifications on initialization
    } else {
      print("User ID is null. Cannot fetch notifications.");
    }
  }

  void _listenToNotificationChanges() {
    print("Current User ID: $userId"); // Debug print

    // Listen for notifications specific to the user ID
    _firestore.collection('notifications')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .listen((snapshot) {
      _notifications.value = snapshot.docs.map((doc) {
        return AppNotification.fromDocument(doc);
      }).toList();
      print("Notifications updated: ${_notifications.length} items");
    }, onError: (error) {
      Get.snackbar('Error', 'Error fetching notifications: $error');
      print("Error fetching notifications: $error"); // Log any errors
    });
  }

  Future<void> addNotification(AppNotification notification) async {
    try {
      _notifications.add(notification);
      await _firestore.collection('notifications').doc(notification.id).set(notification.toJson());
      // Get.snackbar('Success', 'Notification added successfully');
    } catch (e) {
      // Get.snackbar('Error', 'Failed to add notification');
      print("Error adding notification: $e");
    }
  }

  Future<void> removeNotification(String id) async {
    try {
      _notifications.removeWhere((notification) => notification.id == id);
      await _firestore.collection('notifications').doc(id).delete();
      // Get.snackbar('Success', 'Notification removed successfully');
    } catch (e) {
      // Get.snackbar('Error', 'Failed to remove notification');
      print("Error removing notification: $e");
    }
  }

  Future<void> fetchNotificationsByUserId() async {
    final userId = AuthenticationRepository.instance.authUser?.uid;

    if (userId != null) {
      try {
        FirebaseFirestore firestore = FirebaseFirestore.instance;
        final querySnapshot = await firestore
            .collection('notifications')
            .where('userId', isEqualTo: userId)
            .orderBy('timestamp', descending: true)
            .get();

        // Update _notifications with fetched data
        _notifications.value = querySnapshot.docs.map((doc) {
          return AppNotification.fromDocument(doc);
        }).toList();
        print("Notifications fetched: ${_notifications.length} items");
      } catch (e) {
        print("Error fetching notifications: $e");
      }
    }
  }

}
