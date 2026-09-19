import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/models/payment_merhod_model.dart';
import '../../../../../common/widgets/custom_shapes/container/rounded_container.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/functions/helper_function.dart';
import '../../../controllers/checkout_controller.dart';

class TBillingPaymentSection extends StatelessWidget {
  const TBillingPaymentSection({super.key,});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CheckoutController());

    final dark = CustomHelperFunctions.isDarkMode(context);

    return Column(children: [
      SectionHeading(
        title: 'Payment Method',
        buttonTitle: '',
        // buttonTitle: 'Change',
        onPressed: () {},  // Use the selectPaymentMethod function
        // onPressed: () => controller.selectPaymentMethod(context),  // Use the selectPaymentMethod function
      ),
      const SizedBox(height: CustomSizes.xs),
      Obx(() =>
          Row(children: [
            RoundedContainer(
              // backgroundColor: dark ? CustomColors.dark : CustomColors.white,

              showBorder: true,
              width: 55,
              height: 55,
              padding: const EdgeInsets.all(CustomSizes.sm),
              child:Image.network(
                  controller.selectedPaymentMethod.value.image,
                  fit: BoxFit.contain,
                 // color:  dark ? CustomColors.white : CustomColors.dark,
              ),
            ),
            const SizedBox(width: CustomSizes.spaceBtwItems / 2),
            Text(controller.selectedPaymentMethod.value.name,
                style: Theme.of(context).textTheme.bodyLarge),
          ])),
    ]);
  }
}
