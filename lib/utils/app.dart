import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qastlay/bindings/general_bindings.dart';
import 'package:qastlay/utils/constants/colors.dart';
import 'package:qastlay/utils/constants/image_strings.dart';
import 'package:qastlay/utils/theme/theme.dart';
import '../api/message.dart';
import '../data/repositories/order/order_repository.dart';
import '../features/personalization/screens/notifications/notifications.dart';
import '../main.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: CustomAppTheme.lightTheme,
      darkTheme: CustomAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      home: Scaffold(
        backgroundColor: CustomColors.primary,
        appBar: AppBar(
          title: const Text('Qastlay'),
          actions: [
            IconButton(
              icon: Image.asset(
                CustomImages.lightAppLogo,  // Make sure the path is correct
                color: Colors.white, // Optional: Adjust the color if needed
                width: 24.0,   // Optional: Adjust the size if needed
                height: 24.0,  // Optional: Adjust the size if needed
              ),
              onPressed: () {
                Get.toNamed('/message');
              },
            ),
            // IconButton(
            //   icon: const Icon(Icons.notifications),
            //   onPressed: () {
            //     Get.toNamed('/message');
            //   },
            // ),
          ],
        ),
        body: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      ),
      getPages: [
        GetPage(name: '/message', page: () =>  NotificationScreen()),
      ],
    );
  }
}