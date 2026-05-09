import 'package:flutter/material.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> features = [
      {"icon": Icons.flash_on, "title": "Instant Booking"},
      {"icon": Icons.headset_mic, "title": "24/7 Support"},
      {"icon": Icons.lock, "title": "Secure Booking"},
      {"icon": Icons.workspace_premium, "title": "Best Price Guarantee"},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: const Color(0xffe8f0f5),
      child: SizedBox(
        height: 110,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: features.length,
          itemBuilder: (context, index) {
            final feature = features[index];

            return Container(
              width: 300,
              margin: const EdgeInsets.only(left: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 253, 253),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.orange.withOpacity(0.1),
                    child: Icon(feature["icon"], color: Colors.orange),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      feature["title"],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
