import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:qastlay/data/repositories/authentication/repositories_authentication.dart';
import 'package:qastlay/firebase_options.dart';
import 'package:qastlay/stripe_payment/strip_keys.dart';
import 'package:qastlay/utils/app.dart';
import '../api/push_notifications.dart';
import 'features/personalization/controllers/address_controller.dart';
import 'features/personalization/screens/notifications/AppNotification.dart';
import 'features/personalization/screens/notifications/custom_notification_widget.dart';
import 'features/shop/controllers/cart_controller.dart';
import 'features/shop/controllers/checkout_controller.dart';
import 'features/shop/controllers/notification_controller.dart';
import 'features/shop/controllers/order_controller.dart';


final navigatorKey = GlobalKey<NavigatorState>();

Future<void> _firebaseBackgroundMessage(RemoteMessage message) async {
  if (message.notification != null) {
    print("Background notification received: ${message.notification!.title}");
    PushNotifications.showSimpleNotification(
      title: message.notification!.title ?? 'Title',
      body: message.notification!.body ?? 'Body',
      payload: jsonEncode(message.data),
    );

    // Add notification to controllerr
    final notificationController =
    Get.isRegistered<NotificationController>()
        ? Get.find<NotificationController>()
        : Get.put(NotificationController());
    notificationController.addNotification(AppNotification(
      id: message.messageId!,
      message: message.notification!.body!,  // updated field
      userId: message.data['userId'] ?? 'Unknown userId', // assuming you have userId in data
      timestamp: DateTime.now(),  // Convert current timestamp to DateTime
    ));
  }
}

void showNotification({required String title, required String body}) {
  showDialog(
    context: navigatorKey.currentContext!,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Ok"),
        ),
      ],
    ),
  );
}

void showOverlayNotification(BuildContext context, {required String title, required String body}) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      top: 50,
      left: MediaQuery.of(context).size.width * 0.1,
      width: MediaQuery.of(context).size.width * 0.8,
      child: CustomNotificationWidget(title: title, body: body),
    ),
  );

  overlay.insert(overlayEntry);

  // Future.delayed(const Duration(seconds: 3), () {
  //   overlayEntry.remove();});
}

Future<void> main() async {
  Stripe.publishableKey = ApiKeys.stripePublishableKey;

  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Remove the splash logo automatically after a max of 3 seconds as a fallback safety net
  Future.delayed(const Duration(seconds: 3), () {
    FlutterNativeSplash.remove();
  });

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then((FirebaseApp app) {
    Get.put(AuthenticationRepository());
  }).catchError((error) {
    print("Firebase initialization error: $error");
    FlutterNativeSplash.remove();
  });

  // Ensure we instantiate NotificationController to fetch notifications
  Get.put(NotificationController());

  PushNotifications.init();
  if (!kIsWeb) {
    await PushNotifications.initializeLocalNotifications();
  }

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (message.notification != null) {
      final context = navigatorKey.currentContext!;
      String payloadData = jsonEncode(message.data);

      // Add notification to controller
      final notificationController = Get.find<NotificationController>();
      notificationController.addNotification(AppNotification(
        id: message.messageId!,
        message: message.notification!.body!,
        userId: message.data['userId'] ?? 'Unknown userId',
        timestamp: DateTime.now(),
      ));

      print("Foreground message received");
      if (kIsWeb) {
        Future.delayed(const Duration(seconds: 3), () {
          showNotification(title: message.notification!.title!, body: message.notification!.body!);
        });
      } else {
        Future.delayed(const Duration(seconds: 3), () {
          showOverlayNotification(
            context,
            title: message.notification!.title!,
            body: message.notification!.body!,
          );
        });
      }
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    if (message.notification != null) {
      print("Notification opened from background");
      navigatorKey.currentState!.pushNamed("/notifications", arguments: message);
    }
  });

  RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    print("App launched from terminated state via notification");
    Future.delayed(const Duration(seconds: 1), () {
      navigatorKey.currentState!.pushNamed("/notifications", arguments: initialMessage);
    });
  }

  FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundMessage);

  Get.lazyPut(() => AddressController());
  Get.lazyPut(() => OrderController());
  Get.lazyPut(() => CartController());
  Get.lazyPut(() => CheckoutController());
  //now

  runApp(const MyApp());
}
