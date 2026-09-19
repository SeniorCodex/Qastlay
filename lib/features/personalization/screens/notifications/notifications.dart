import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:qastlay/common/widgets/appbar/appbar.dart';
import 'package:qastlay/features/shop/controllers/notification_controller.dart';
import 'package:qastlay/utils/constants/sizes.dart';
import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/functions/helper_function.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController controller = Get.find<NotificationController>();

  @override
  void initState() {
    super.initState();
    // Fetch notifications when the screen is initialized
    controller.fetchNotificationsByUserId();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(
        title: Text('Notifications'),
        showBackArrow: true,
      ),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return  Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Iconsax.notification, size: 60, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'No notifications available Yet!',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Get.off(() => const NavigationMenu()),
                  child: const Text(
                    "Let's fill it",
                    style: TextStyle(color: CustomColors.primary),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            // Refresh notifications when user pulls down
            await controller.fetchNotificationsByUserId();
          },
          child: Padding(
            padding: const EdgeInsets.all(CustomSizes.defaultSpace),
            child: ListView.builder(
              itemCount: controller.notifications.length,
              itemBuilder: (context, index) {
                final notification = controller.notifications[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: CustomSizes.sm),
                  child: RoundedContainer(
                    backgroundColor: CustomHelperFunctions.isDarkMode(context)
                        ? CustomColors.dark
                        : CustomColors.light,
                    showBorder: true,
                    child: ListTile(
                      title: Text(notification.message),
                      subtitle: Text(
                        'Date: ${_formatDate(notification.timestamp)}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          _showDeleteConfirmationDialog(context, controller, notification.id);
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }

  String _formatDate(DateTime date) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm');
    return formatter.format(date);
  }

  void _showDeleteConfirmationDialog(BuildContext context, NotificationController controller, String notificationId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Notification'),
          content: const Text('Are you sure you want to delete this notification?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Delete'),
              onPressed: () {
                controller.removeNotification(notificationId);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
