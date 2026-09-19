import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/features/shop/screens/payment/payment_success.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../common/widgets/list_titles/settings_menu_title.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/checkout_controller.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutController = Get.find<CheckoutController>();

    return Scaffold(
      appBar: CustomAppbar(
        showBackArrow: true,
        title: Text(
          'Payments',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(CustomSizes.defaultSpace),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60),
                child: RoundedContainer(
                  showBorder: true,
                  child: Padding(
                    padding: const EdgeInsets.all(CustomSizes.md),
                    child: Column(
                      children: [
                        const SizedBox(height: CustomSizes.spaceEtwSections * 2),
                        const SettingsMenuTitle(
                          icon: Iconsax.user,
                          title: 'Hind Badawi',
                          subTitle: '11122333',
                        ),
                        const SizedBox(height: CustomSizes.spaceBtwItems),
                        RoundedContainer(
                          showBorder: true,
                          child: Padding(
                            padding: const EdgeInsets.all(CustomSizes.md),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Current Balance:',
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                                const SizedBox(width: CustomSizes.spaceBtwItems),
                                Expanded(
                                  child: Text(
                                    'SDG 4000',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: CustomSizes.spaceBtwItems),
                        RoundedContainer(
                          showBorder: true,
                          child: Padding(
                            padding: const EdgeInsets.all(CustomSizes.md),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Total Amount:',
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                                const SizedBox(width: CustomSizes.spaceBtwItems),
                                Expanded(
                                  child: Text(
                                    'SDG 2000',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: CustomSizes.spaceBtwItems),
                        RoundedContainer(
                          showBorder: true,
                          child: Padding(
                            padding: const EdgeInsets.all(CustomSizes.md),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'First Installment:',
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                                const SizedBox(width: CustomSizes.spaceBtwItems),
                                Expanded(
                                  child: Text(
                                    'SDG 2000',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: CustomSizes.spaceEtwSections),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Enter the Required Amount:',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: CustomSizes.spaceBtwItems),
                            TextFormField(
                              validator: (value) => CustomValidation.validateEmptyText('Amount', value),
                              decoration: const InputDecoration(
                                labelText: 'Enter First Installment',
                                prefixIcon: Icon(Iconsax.money),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: CustomSizes.spaceEtwSections),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Get.to(() => const PaymentSuccess()),
                            child: const Text(
                              'Continue',
                              style: TextStyle(letterSpacing: 1),
                            ),
                          ),
                        ),
                        const SizedBox(height: CustomSizes.spaceBtwItems),
                      ],
                    ),
                  ),
                ),
              ),
              Obx(() {
                final paymentMethod = checkoutController.selectedPaymentMethod.value;
                return Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: CustomColors.borderPrimary),
                    borderRadius: BorderRadius.circular(200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: Image.network(paymentMethod.image), // Display dynamic image
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}