import 'package:flutter/material.dart';
import 'package:qastlay/common/widgets/image_text_widgets/widgets/vertical_image_widget.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/functions/helper_function.dart';

enum ImageSource2 { network, asset }

class VerticalImageText extends StatelessWidget {
  const VerticalImageText({
    super.key,
    this.source = ImageSource2.network,
    required this.title,
    required this.image,
    this.textColor = CustomColors.white,
    this.backgroundColor,
    this.onTap,
  });

  final ImageSource2 source;
  final String title, image;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = CustomHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: CustomSizes.spaceBtwItems),
        child: Column(
          children: [
            VerticalImageWidget(
              backgroundColor: backgroundColor,
              source: source,
              image: image,
              dark: dark,
            ),
            const SizedBox(height: CustomSizes.spaceBtwItems / 2),
            SizedBox(
              width: 65,
              child: Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .apply(color: textColor),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }
}
