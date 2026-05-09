import 'package:flutter/material.dart';
import 'success_page.dart';
import 'package:travel_mate/core/state/currency_controller.dart';
import 'package:travel_mate/core/utils/currency_helper.dart';

class CheckoutPage extends StatelessWidget {
  final double total;

  const CheckoutPage({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0f1e),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Checkout"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔥 ORDER SUMMARY
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ValueListenableBuilder(
                    valueListenable: CurrencyController.selectedCurrency,
                    builder: (context, currency, _) {

                      double converted = convertCurrency(total, currency);

                      return _row(
                        "Total Amount",
                        "$currency ${converted.toStringAsFixed(2)}",
                      );
                    },
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// 🔥 CONFIRM BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 55),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SuccessPage(),
                  ),
                );
              },
              child: const Text("Confirm Booking"),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}