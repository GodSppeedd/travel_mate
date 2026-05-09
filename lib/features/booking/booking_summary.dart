import 'package:flutter/material.dart';
import 'checkout_page.dart';
import 'package:travel_mate/core/state/currency_controller.dart';
import 'package:travel_mate/core/utils/currency_helper.dart';

class BookingSummaryPage extends StatelessWidget {
  final String title;
  final double price;
  final DateTime date;
  final int adults;
  final int children;
  final int infants;

  const BookingSummaryPage({
    super.key,
    required this.title,
    required this.price,
    required this.date,
    required this.adults,
    required this.children,
    required this.infants,
  });

  @override
  Widget build(BuildContext context) {
    final totalPeople = adults + children;
    final totalPrice = totalPeople * price;

    return Scaffold(
      backgroundColor: const Color(0xFF0a0f1e),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Booking Summary"),
        actions:  [
          Padding(
            padding: EdgeInsets.all(10),
            child: ValueListenableBuilder(
            valueListenable: CurrencyController.selectedCurrency,
            builder: (context, currency, _) {
              return Chip(
                label: Text(currency),
                backgroundColor: Colors.orange,
              );
            },
            ),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔥 SUMMARY CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _row("Tour", title),
                  _row("Date",
                      "${date.day}/${date.month}/${date.year}"),
                  _row("Travelers",
                      "$adults Adult, $children Child, $infants Infant"),
              ValueListenableBuilder(
                valueListenable: CurrencyController.selectedCurrency,
                builder: (context, currency, _) {

                  double converted = convertCurrency(price, currency);

                  return _row(
                    "Price / Person",
                    "$currency ${converted.toStringAsFixed(2)}",
                  );
                },
              ),

                  const Divider(),
                ],
              ),
            ),

            const Spacer(),

            /// 🔥 BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 55),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutPage(total: totalPrice),
                  ),
                );
              },
              child: const Text("Proceed to Checkout"),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}