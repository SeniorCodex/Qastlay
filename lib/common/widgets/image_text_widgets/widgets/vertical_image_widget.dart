import 'package:flutter/cupertino.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/functions/helper_function.dart';
import '../vertical_image_text.dart';

class VerticalImageWidget extends StatelessWidget {
  const VerticalImageWidget({
    super.key,
    required this.backgroundColor,
    required this.source,
    required this.image,
    required this.dark,
  });

  final Color? backgroundColor;
  final ImageSource2 source;
  final String image;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 66,
      height: 66,
      padding: const EdgeInsets.all(CustomSizes.md),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ??
            (CustomHelperFunctions.isDarkMode(context)
                ? CustomColors.dark
                : CustomColors.white),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: _image(),
      ),
    );
  }

  Image _image() {
    if (source == ImageSource2.network) {
      return Image.network(
        image,
        fit: BoxFit.cover,
        color: dark ? CustomColors.light : CustomColors.dark,
      );
    }
    return Image.asset(
      image,
      fit: BoxFit.cover,
      color: dark ? CustomColors.light : CustomColors.dark,
    );
  }
}
