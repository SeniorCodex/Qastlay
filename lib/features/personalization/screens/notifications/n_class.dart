// import 'dart:convert';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:get/get.dart';
// import 'notifications.dart';
//
// class PushNotifications {
//   static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//
//   static Future<void> initLocalNotifications() async {
//     const androidInitializationSettings = AndroidInitializationSettings('app_icon');
//     const settings = InitializationSettings(android: androidInitializationSettings);
//
//     try {
//       await _flutterLocalNotificationsPlugin.initialize(
//         settings,
//         onDidReceiveNotificationResponse: (NotificationResponse notificationResponse) async {
//           final payload = notificationResponse.payload;
//           if (payload != null) {
//             try {
//               final data = jsonDecode(payload);
//               Get.to(() => NotificationsScreen()); // Adjust navigation if necessary
//             } catch (e) {
//               print('Error decoding JSON from payload: $e');
//             }
//           }
//         },
//       );
//     } catch (e) {
//       print('Error initializing local notifications: $e');
//     }
//   }
//
//   static Future<void> showNotification({
//     required String title,
//     required String body,
//     required String payload,
//   }) async {
//     const androidChannelSpecifics = AndroidNotificationDetails(
//       'order_notifications',
//       'Order Notifications',
//       description: 'Notifications about orders',
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     const notificationDetails = NotificationDetails(android: androidChannelSpecifics);
//
//     try {
//       await _flutterLocalNotificationsPlugin.show(
//         0, // Notification ID (must be unique to avoid overwriting previous notifications)
//         title,
//         body,
//         notificationDetails,
//         payload: payload,
//       );
//     } catch (e) {
//       print('Error showing local notification: $e');
//     }
//   }
// }