import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qastlay/features/shop/screens/payment/payment_completed.dart';
import 'package:qastlay/utils/constants/image_strings.dart';
import '../../../../common/widgets/success_screen/success_screen.dart';
import '../../../../data/repositories/order/order_repository.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});


  @override
  Widget build(BuildContext context) {
    Get.put(OrderRepository());
    return Scaffold(
      body: SuccessScreen(image:CustomImages.checked, title: 'Successfully Payment', subTitle: 'The installment has been paid successfully.',
        onPressed: ()=>Get.to(()=>const PaymentCompleted()),),
    );
  }
}
