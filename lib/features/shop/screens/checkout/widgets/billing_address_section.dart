import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../personalization/controllers/address_controller.dart';

class TBillingAddressSection extends StatelessWidget {
  const TBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final addressController = AddressController.instance;

    return Obx(()=>
       Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHeading(
          title: 'Your Address',
          buttonTitle: 'Change',
          onPressed: () => addressController.selectNewAddressPopup(context),
        ),
         const SizedBox(height: CustomSizes.spaceBtwItems),
        addressController.selectedAddress.value.id.isNotEmpty
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Row(
             children: [
               const Icon(Iconsax.user, color: Colors.grey, size: 16),
               const SizedBox(width: CustomSizes.spaceBtwItems),
               Text(addressController.selectedAddress.value.name ?? '',
                   style: Theme.of(context).textTheme.bodyLarge),
             ],
           ),
            const SizedBox(height: CustomSizes.spaceBtwItems / 2),
            Row(children: [
              const Icon(Iconsax.mobile, color: Colors.grey, size: 16),
              const SizedBox(width: CustomSizes.spaceBtwItems),
              Text(addressController.selectedAddress.value.phoneNumber ?? '',
                  style: Theme.of(context).textTheme.bodyMedium),
            ]),
            const SizedBox(height: CustomSizes.spaceBtwItems / 2),
            Row(children: [
              const Icon(Iconsax.location,
                  color: Colors.grey, size: 16),
              const SizedBox(width: CustomSizes.spaceBtwItems),
              Expanded(
                child: Text(
                  '${addressController.selectedAddress.value.street}, '
                      '${addressController.selectedAddress.value.city}, '
                      '${addressController.selectedAddress.value.state} ',
                  style: Theme.of(context).textTheme.bodyMedium,
                  softWrap: true,
                ),
              ),
            ]),
          ],
        )
            : Text('Select Address',
            style: Theme.of(context).textTheme.bodyMedium),
      ]),
    );
  }
}
