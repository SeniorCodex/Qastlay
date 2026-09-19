// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import '../utils/app.dart';
//
// class FirebaseApi {
//   late final FirebaseMessaging _firebaseMessaging;
//   late final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
//
//   FirebaseApi() {
//     _firebaseMessaging = FirebaseMessaging.instance;
//     _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//   }
//
//   Future<void> initNotifications() async {
//     // Configure Local Notification Initialization
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//     const InitializationSettings initializationSettings =
//     InitializationSettings(android: initializationSettingsAndroid);
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) async {
//         final String? payload = response.payload;
//         if (payload != null) {
//           navigatorKey.currentState?.pushNamed('/notification_screen');
//         }
//       },
//     );
//
//     // Request iOS Permissions
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//         alert: true, badge: true, sound: true);
//     print('User granted permission: ${settings.authorizationStatus}');
//
//     // Retrieve and log the FCM Token
//     String? token = await _firebaseMessaging.getToken();
//     print("FCM Token: $token");
//
//     // Handle messages when the app is closed (initial message)
//     FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//       if (message != null) {
//         _handleMessage(message);
//       }
//     });
//
//     // Handle messages when the app is in the foreground
//     FirebaseMessaging.onMessage.listen(_showNotification);
//
//     // Handle messages when the app is opened from background notification
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
//
//     // Background Message Handler
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }
//
//   Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//     await Firebase.initializeApp();
//     print('Handling a background message: ${message.messageId}');
//   }
//
//   void _handleMessage(RemoteMessage message) {
//     navigatorKey.currentState?.pushNamed(
//       '/notification_screen',
//       arguments: message,
//     );
//   }
//
//   Future<void> _showNotification(RemoteMessage message) async {
//     RemoteNotification? notification = message.notification;
//     AndroidNotification? android = message.notification?.android;
//
//     if (notification != null && android != null) {
//       const AndroidNotificationDetails androidPlatformChannelSpecifics =
//       AndroidNotificationDetails(
//         'default_channel',
//         'Default Channel',
//         channelDescription: 'Default channel for notifications',
//         importance: Importance.max,
//         priority: Priority.high,
//         showWhen: true,
//       );
//       const NotificationDetails platformChannelSpecifics =
//       NotificationDetails(android: androidPlatformChannelSpecifics);
//       await _flutterLocalNotificationsPlugin.show(
//         notification.hashCode,
//         notification.title,
//         notification.body,
//         platformChannelSpecifics,
//         payload: 'Default',
//       );
//     }
//   }
// }