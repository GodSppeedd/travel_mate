import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
      child: Stack(
        children: [
          Image.asset(
            "assets/images/hero.jpg",
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Container(height: 250, color: Colors.black.withOpacity(0.4)),

          const Positioned.fill(
            child: Center(
              child: Text(
                "Explore. Enjoy.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
