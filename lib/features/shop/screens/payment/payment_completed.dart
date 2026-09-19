import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/utils/constants/image_strings.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../common/widgets/list_titles/settings_menu_title.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/checkout_controller.dart';

class PaymentCompleted extends StatelessWidget {
  const PaymentCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutController = Get.find<CheckoutController>();

    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Your Account',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              const SizedBox(height: CustomSizes.spaceEtwSections * 2),
              Stack(

                alignment: Alignment.topCenter, // Center the image horizontally
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 60), // Position the RoundedContainer below the image
                    child: RoundedContainer(
                      showBorder: true,
                      child: Padding(
                        padding: const EdgeInsets.all(CustomSizes.md),
                        child: Column(
                          children: [
                            const SizedBox(height: CustomSizes.spaceEtwSections *2),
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
                                      child: Text('Current Balance: ',
                                        style: Theme.of(context).textTheme.bodyLarge,
                                      ),
                                    ),
                                    const SizedBox(width: CustomSizes.spaceBtwItems),
                                    Expanded(
                                      child: Text('SDG 4000',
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
                                      child: Text('Next Installment: ',
                                        style: Theme.of(context).textTheme.bodyLarge,
                                      ),
                                    ),
                                    const SizedBox(width: CustomSizes.spaceBtwItems),
                                    Expanded(
                                      child: Text('SDG 2000',
                                        style: Theme.of(context).textTheme.headlineSmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: CustomSizes.spaceEtwSections),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => Get.offAll(() => const NavigationMenu()),
                                child: const Text('Exit', style: TextStyle(letterSpacing: 1)),
                              ),
                            ),
                            const SizedBox(height: CustomSizes.spaceBtwItems*2),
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
            ],
          ),
        ),
      ),
    );
  }
}