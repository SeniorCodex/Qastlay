import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../../navigation_menu.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/functions/helper_function.dart';
import '../../../controllers/order_controller.dart';
import '../../../models/oders_model.dart';

class TOrderListItems extends StatelessWidget {
  const TOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller only once
    final OrderController controller = Get.find<OrderController>();

    return FutureBuilder(
      future: controller.fetchUserOrders(),
      builder: (context, snapshot) {
        // Handle loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        // Handle empty orders case
        if (!snapshot.hasData || (snapshot.data as List).isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Iconsax.box, size: 60, color: Colors.grey),
                const SizedBox(height: 16),
                 Text(
                  'No Orders Yet!',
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

        // Process orders data
        final List<OrdersModel> orders = snapshot.data!;
        return ListView.separated(
          itemCount: orders.length,
          separatorBuilder: (context, index) =>
          const SizedBox(height: CustomSizes.spaceBtwItems),
          itemBuilder: (context, index) {
            final OrdersModel order = orders[index];
            return RoundedContainer(
              showBorder: true,
              backgroundColor: CustomHelperFunctions.isDarkMode(context)
                  ? CustomColors.dark
                  : CustomColors.light,
              child: Padding(
                padding: const EdgeInsets.all(CustomSizes.md),
                child: Column(
                  children: [
                    // Top Row
                    Row(
                      children: [
                        const Icon(Iconsax.ship),
                        const SizedBox(width: CustomSizes.spaceBtwItems / 2),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.orderStatusText,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .apply(
                                  color: CustomColors.primary,
                                  fontWeightDelta: 1,
                                ),
                              ),
                              Text(
                                order.formattedOrderDate,
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Iconsax.arrow_right_34,
                              size: CustomSizes.iconSm),
                        ),
                      ],
                    ),
                    const SizedBox(height: CustomSizes.spaceBtwItems),
                    // Second Row
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Iconsax.tag),
                          const SizedBox(width: CustomSizes.spaceBtwItems / 2),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Order',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              Text(
                                '[#${order.id}]',
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // const SizedBox(width: CustomSizes.spaceBtwItems),
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Iconsax.calendar),
                          const SizedBox(width: CustomSizes.spaceBtwItems / 2),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Receiving Date',
                                  style: Theme.of(context).textTheme.labelMedium),
                              Text(order.formattedDeliveryDate ?? '',
                                  style: Theme.of(context).textTheme.titleMedium),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}