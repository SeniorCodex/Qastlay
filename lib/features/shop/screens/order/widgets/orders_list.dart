import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/functions/helper_function.dart';
import 'product_text.dart';
import 'info_items.dart';

class OrdersListItems extends StatelessWidget {
  final String orderId;
  final DateTime orderDate;
  final List<Map<String, dynamic>> productDetails;

  const OrdersListItems({
    super.key,
    required this.orderId,
    required this.orderDate,
    required this.productDetails,
  });

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return RoundedContainer(
      showBorder: true,
      padding: const EdgeInsets.all(CustomSizes.md),
      backgroundColor: dark ? CustomColors.dark : CustomColors.light,
      child: Padding(
        padding: const EdgeInsets.all(CustomSizes.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Iconsax.ship, size: CustomSizes.iconMd),
                const SizedBox(width: CustomSizes.spaceBtwItems / 2),
                Text(
                  'Products',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .apply(color: CustomColors.primary, fontWeightDelta: 1),
                ),
              ],
            ),
            const SizedBox(height: CustomSizes.spaceBtwItems),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: productDetails.map((detail) => ProductText(
                  text: '${detail['name']}'
              )).toList(),
            ),
            const SizedBox(height: CustomSizes.spaceBtwItems),
            Row(
              children: [
                Expanded(
                  child: InfoItem(
                    icon: Iconsax.tag,
                    label: 'Order ID',
                    value: orderId,
                  ),
                ),
                Expanded(
                  child: InfoItem(
                    icon: Iconsax.calendar,
                    label: 'Order Date',
                    value: '${orderDate.toLocal()}'.split(' ')[0], // Date only
                  ),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}