import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/utils/validators/validation.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/address_controller.dart';
import 'address.dart';

class AddNewAddress extends StatelessWidget {
  const AddNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;

    return Scaffold(
      appBar: const CustomAppbar(
          showBackArrow: true, title: Text('Add new Address')),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(CustomSizes.defaultSpace),

          child: Form(
            key: controller.addressFormKey,
            child: Column(
              children: [
                TextFormField(
                    controller: controller.name,
                    validator:(value)=> CustomValidation.validateEmptyText('Name' , value),
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.user), labelText: 'Name')),
                const SizedBox(height: CustomSizes.spaceBtwInputFields),
                TextFormField(
                    controller: controller.phoneNumber,
                    validator:(value)=> CustomValidation.validateEmptyText('Phone Number' , value),
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.mobile), labelText: 'Phone Number')),
                const SizedBox(height: CustomSizes.spaceBtwInputFields),
                TextFormField(
                    controller: controller.city,
                    validator:(value)=> CustomValidation.validateEmptyText('City' , value),
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.building), labelText: 'City')),
                const SizedBox(height: CustomSizes.spaceBtwInputFields),
            TextFormField(
                          controller: controller.state,
                          validator:(value)=> CustomValidation.validateEmptyText('State' , value),
                          decoration: const InputDecoration(prefixIcon: Icon(Iconsax.activity), labelText: 'State')),
              const SizedBox(height: CustomSizes.spaceBtwInputFields),

              TextFormField(
                    controller: controller.street,
                    validator:(value)=> CustomValidation.validateEmptyText('Street' , value),
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.buliding4), labelText: 'Street')),



              // Row(
              //   children: [
              //     Expanded(
              //       child: TextFormField(
              //           controller: controller.street,
              //           validator:(value)=> CustomValidation.validateEmptyText('Street' , value),
              //           decoration: const InputDecoration(prefixIcon: Icon(Iconsax.buliding4), labelText: 'Street')),
              //     ),
              //     const SizedBox(width: CustomSizes.md),
              //     Expanded(
              //       child: TextFormField(
              //           controller: controller.postalCode,
              //           validator:(value)=> CustomValidation.validateEmptyText('Postal Code' , value),
              //           decoration: const InputDecoration(prefixIcon: Icon(Iconsax.code), labelText: 'Postal Code')),
              //     ),
              //   ],
              // ),
                const SizedBox(height: CustomSizes.spaceBtwInputFields),
                // Row(
                //   children: [
                //     Expanded(child: TextFormField(
                //          controller: controller.city,
                //          validator:(value)=> CustomValidation.validateEmptyText('City' , value),
                //         decoration: const InputDecoration(prefixIcon: Icon(Iconsax.building), labelText: 'City')),),
                //       const SizedBox(width: CustomSizes.md),
                //       Expanded(
                //         child: TextFormField(
                //             controller: controller.state,
                //             validator:(value)=> CustomValidation.validateEmptyText('State' , value),
                //             decoration: const InputDecoration(prefixIcon: Icon(Iconsax.activity), labelText: 'State')),)
                //   ],
                // ),
                // const SizedBox(height: CustomSizes.spaceBtwInputFields),

                // TextFormField(
                //     controller: controller.country,
                //     validator:(value)=> CustomValidation.validateEmptyText('Country' , value),
                //     decoration: const InputDecoration(prefixIcon: Icon(Iconsax.discount_circle), labelText: 'Country')),
                // const SizedBox(height: CustomSizes.spaceBtwInputFields),
                SizedBox(width: double.infinity,child: ElevatedButton(onPressed: () async {
                  if (controller.addressFormKey.currentState!.validate()) {
                    await controller.addNewAddress();
                    Get.off(() => const UserAddressScreen());
                  }
                },
                    child: const Text('Save'),),)
                //=>Get.to(const UserAddressScreen()
              ],
            ), // Column
          ),
        ),
      ),
    );
  }
}
