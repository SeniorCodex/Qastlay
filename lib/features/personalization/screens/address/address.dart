import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/features/personalization/controllers/address_controller.dart';
import 'package:qastlay/features/personalization/screens/address/widgets/single_address.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/functions/cloud_helper_functions.dart';
import '../../models/address_model.dart';
import 'add_new_address.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());

    return Scaffold(
      appBar: CustomAppbar(
        showBackArrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: CustomColors.primary,
        onPressed: () => Get.to(() => const AddNewAddress()),
        child: const Icon(Iconsax.add, color: CustomColors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(CustomSizes.defaultSpace),
        child: Obx(
              () => FutureBuilder<List<AddressModel>>(
                key: Key(controller.refreshData.value.toString()),
                future: controller.getAllUserAddresses(),
                builder: (context, snapshot) {
                final response = TCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                if (response != null) return response;

              final addresses = snapshot.data!;

              if (addresses.isEmpty) {
                return  Center(
                  // child:  Column(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     const Icon(Iconsax.location, size: 60, color: Colors.grey),
                  //     const SizedBox(height: 16),
                  //     Text(
                  //       'No addresses found. Please add a new address!',
                  //       style: Theme.of(context).textTheme.bodyMedium,
                  //     ),
                  //   ],
                  child: Text('No addresses found. Please add a new address.'),
                );
              }

               return ListView.builder(
                shrinkWrap: true,
                itemCount: addresses.length,
                itemBuilder: (_, index) => SingleAddress(
                  address: addresses[index],
                  onTap: () => controller.selectAddress(addresses[index]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}