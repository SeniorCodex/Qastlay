import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:qastlay/features/personalization/controllers/user_controller.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/shimmer/shimmer_effect.dart';
import '../images/circular_image.dart';

class UserProfileTitle extends StatelessWidget {
  const UserProfileTitle({
    super.key, required this.onPressed,
  });
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return ListTile(
      leading: Obx(() {
        final networkImage = controller.user.value.ProfilePicture;
        final image = networkImage.isNotEmpty
            ? networkImage
            : CustomImages.user;
        return controller.imageUploading.value
            ? const TShimmerEffect(
            width: 50, height: 50, radius: 50)
            : CircularImage(
            image: image,
            width: 50,
            height: 50,
            padding: 0,
            isNetworkImage: networkImage.isNotEmpty);
      }),
      title:Text(controller.user.value.fullName,style: Theme.of(context).textTheme.headlineSmall!.apply(color: CustomColors.white,),),
      subtitle:Text(controller.user.value.email,style: Theme.of(context).textTheme.bodyMedium!.apply(color: CustomColors.white,),),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit,color: CustomColors.white,),),
    );
  }
}
