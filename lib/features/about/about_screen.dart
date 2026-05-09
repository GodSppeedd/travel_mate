import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text("About", style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Welcome
              const Text(
                "Welcome to Booking Bash",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 12),

              /// 🔥 Big Heading
              const Text(
                "Explore. Enjoy. Save More.",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2E7A),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Your passport to hassle-free travel experiences! Discover the world's attractions, tours, and experiences with ease...",
                style: TextStyle(height: 1.5),
              ),

              const SizedBox(height: 30),

              /// 🔹 Image Grid
              _imageGrid(),

              const SizedBox(height: 30),

              /// 🔹 Promo Banner
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "assets/images/about/sample.jpg",
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 180,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        "We are always on the hunt for the best deals for all sort of experiences and attractions in the city.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// 🔹 Team Section
              const Text(
                "Our Strength, Our Team",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
              ),

              const SizedBox(height: 20),

              _teamCard("John Doe, CEO"),
              const SizedBox(height: 20),
              _teamCard("John Doe, CTO"),

              const SizedBox(height: 30),

              /// 🔹 Features Row
              Row(
                children: [
                  Expanded(
                    child: _featureCard("Instant Bookings & Confirmations"),
                  ),
                  SizedBox(width: 12),
                  Expanded(child: _featureCard("Best Price Guarantee")),
                ],
              ),

              const SizedBox(height: 30),

              /// 🔹 Footer Section
              const Divider(),

              const SizedBox(height: 10),

              const Text("Speak to our expert +91 12345 67890"),

              const SizedBox(height: 20),

              const Text("© The Bookingbash 2025. All Rights Reserved."),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _imageGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            "assets/images/about/banner.jpg",
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  static Widget _teamCard(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 180,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  static Widget _featureCard(String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
