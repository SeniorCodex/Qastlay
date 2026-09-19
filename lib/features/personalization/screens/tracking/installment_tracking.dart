import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/common/widgets/custom_shapes/container/rounded_container.dart';
import 'package:qastlay/navigation_menu.dart';
import 'package:qastlay/utils/constants/colors.dart';
import 'package:qastlay/utils/constants/sizes.dart';
import 'package:intl/intl.dart';
import '../../../../common/styles/shadows.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/functions/helper_function.dart';
import '../../../shop/controllers/bank_account_controller.dart';
import '../../../shop/models/installment_tracking_model.dart';

class InstallmentTrackingScreen extends StatefulWidget {
  const InstallmentTrackingScreen({super.key});

  @override
  _InstallmentTrackingScreenState createState() => _InstallmentTrackingScreenState();
}

class _InstallmentTrackingScreenState extends State<InstallmentTrackingScreen> {
  Timer? _trackingUpdateTimer;
  final BankAccountController bankAccountController = Get.find<BankAccountController>();

  @override
  void initState() {
    super.initState();
    // Fetch and update tracking data immediately, then every 5 seconds
    bankAccountController.updateTrackingList();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: CustomAppbar(
        title: Text('Installment Tracking', style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: Obx(() {
        final trackingList = bankAccountController.trackingList;

        if (trackingList.isEmpty) {
          return _buildEmptyState(context);
        }

        return ListView.separated(
          padding: const EdgeInsets.all(CustomSizes.defaultSpace),
          itemCount: trackingList.length,
          separatorBuilder: (context, index) => const SizedBox(height: CustomSizes.spaceBtwItems),
          itemBuilder: (context, index) {
            final InstallmentTrackingModel installment = trackingList[index];

            return Container(
              decoration: BoxDecoration(
                boxShadow: [ShadowStyle.verticalProductShadow],
                borderRadius: BorderRadius.circular(CustomSizes.productImageRadius),
                color: Colors.white,
              ),
              child: RoundedContainer(
                backgroundColor: dark ? CustomColors.dark : CustomColors.white,
                showBorder: true,
                child: Padding(
                  padding: const EdgeInsets.all(CustomSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Iconsax.money, color: CustomColors.primary),
                          const SizedBox(width: CustomSizes.spaceBtwItems / 2),
                          Text(
                            'Track the installments',
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                              color: CustomColors.primary,
                              fontWeightDelta: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: CustomSizes.spaceBtwItems),
                      _buildInfoRow(context, 'Total Price', 'SDG ${installment.totalPrice.toStringAsFixed(2)}'),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      _buildInfoRow(context, 'Installment Amount', 'SDG ${installment.installmentAmount.toStringAsFixed(2)}'),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      _buildInfoRow(context, 'Payment Date', _formatDate(installment.installmentDate)),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      _buildInfoRow(context, 'Total Payments', '${installment.totalPayments} Months'),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      _buildInfoRow(context, 'Current Payment', '${installment.currentPayment} Months',
                          color: installment.currentPayment == installment.totalPayments ? Colors.green : Colors.redAccent),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      _buildInfoRow(
                        context,
                        'Remaining Amount',
                        'SDG ${installment.remainingAmount.toStringAsFixed(2)}',
                        color: installment.remainingAmount == 0.0 ? Colors.green : Colors.redAccent,
                      ),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                      if (installment.remainingAmount == 0.0)
                        _buildInfoRow(
                          context,
                          'Status',
                          'You made all payments',
                          color: Colors.green,
                        )
                      else
                        _buildInfoRow(
                          context,
                          'Next Installment',
                          'SDG ${installment.installmentAmount.toStringAsFixed(2)}',
                        ),
                      const SizedBox(height: CustomSizes.spaceBtwItems / 2),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Iconsax.money, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No Installments Yet!',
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
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value, {Color? color}) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return RoundedContainer(
      backgroundColor: dark ? CustomColors.dark : CustomColors.white,
      showBorder: true,
      padding: const EdgeInsets.all(CustomSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(width: CustomSizes.spaceBtwItems),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(date);
  }
}