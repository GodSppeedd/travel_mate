import 'package:flutter/material.dart';
import 'package:travel_mate/core/utils/price_utils.dart';
import 'package:travel_mate/core/state/currency_controller.dart';

class DestinationCard extends StatelessWidget {
  final String imagepath;
  final String place;
  final String description;
  final double price;
  final bool isHorizontal;

  // 🔥 NEW FLAGS
  final bool showPrice;
  final bool showDescription;

  const DestinationCard({
    super.key,
    required this.imagepath,
    required this.place,
    this.description = "",
    this.price = 0,
    this.isHorizontal = false,
    this.showPrice = true,
    this.showDescription = true,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: CurrencyController.selectedCurrency,
      builder: (context, value, _) {
        return Container(
          width: isHorizontal ? 180 : double.infinity,
          margin: EdgeInsets.only(
            right: isHorizontal ? 16 : 0,
            bottom: isHorizontal ? 0 : 16,
          ),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.asset(
                    imagepath,
                    height: isHorizontal ? 130 : 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // 🔥 DESCRIPTION (Optional)
                      if (showDescription && description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],

                      // 🔥 PRICE (Optional)
                      if (showPrice) ...[
                        const SizedBox(height: 4),
                        Text(
                          formatPrice(price),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
