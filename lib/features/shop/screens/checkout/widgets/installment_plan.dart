import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../models/home_view_model.dart';

class InstallmentPlan extends StatelessWidget {
  static final cartController = Get.find<HomeViewModel>();
  final GlobalKey<FormState> formKey;

  const InstallmentPlan({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          const SectionHeading(
            title: 'Choose the installment plan',
            showActionButton: false,
          ),
          const SizedBox(height: CustomSizes.spaceBtwItems),
          Obx(() => DropdownButtonFormField<int>(
            value: [3, 6, 9, 12, 18].contains(cartController.selectedMothPlan.value)
                ? cartController.selectedMothPlan.value
                : null,
            hint: Text(cartController.selectedMothName.value.isNotEmpty
                ? cartController.selectedMothName.value
                : 'Select Plan'),
            disabledHint: Text(cartController.selectedMothName.value),
            decoration: const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
            onChanged: (value) {
              if (value != null) {
                cartController.updatePlan(value);
                cartController.calculateMonthlyInstallment();  // Calculate monthly installment whenever plan changes
              }
            },
            items: [3, 6, 9, 12, 18].map((option) {
              return DropdownMenuItem(
                value: option,
                child: Text('$option Months'),
              );
            }).toList(),
            validator: (value) {
              if (value == null) {
                return 'Please select an installment plan';
              }
              return null;
            },
          )),
          const SizedBox(height: CustomSizes.spaceBtwItems),
        ],
      ),
    );
  }
}