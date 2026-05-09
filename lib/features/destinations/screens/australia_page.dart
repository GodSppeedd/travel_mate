import 'package:flutter/material.dart';
import 'melbourne_page.dart';

class AustraliaPage extends StatelessWidget {
  const AustraliaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Australia")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Explore cities in Australia",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // 🔥 MELBOURNE
          _cityCard(
            context,
            "Melbourne",
            "assets/images/destinations/epic_experience/melbournee.jpg",
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MelbournePage()),
              );
            },
          ),

          const SizedBox(height: 12),

          // 🔥 SYDNEY (dummy for now)
          _cityCard(
            context,
            "Sydney",
            "assets/images/destinations/popular_destinations/sydney.jpg",
            () {},
          ),

          const SizedBox(height: 12),

          // 🔥 BRISBANE (dummy)
          _cityCard(
            context,
            "Brisbane",
            "assets/images/destinations/popular_destinations/brisbane.jpg",
            () {},
          ),
        ],
      ),
    );
  }

  Widget _cityCard(
    BuildContext context,
    String name,
    String image,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
        child: Container(
          alignment: Alignment.bottomLeft,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.black.withOpacity(0.3),
          ),
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
