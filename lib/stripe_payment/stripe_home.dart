import 'package:flutter/material.dart';
import 'package:qastlay/stripe_payment/payment_manager.dart';

class StripeHome extends StatelessWidget {
  const StripeHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: ()=>PaymentManager.makePayment(400, "EGP"),
              child: const Padding(
                padding: EdgeInsets.all(10.0),
                child: Text("Pay",),
              ),
            )
          ],
        ),
      ),
    );
  }
}
