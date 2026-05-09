import 'package:flutter/material.dart';

class PopularDestinations extends StatelessWidget {
  const PopularDestinations({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> places = [
      {
        "image": "assets/images/destinations/popular_destinations/paris.jpg",
        "title": "Paris",
        "subtitle": "France",
      },
      {
        "image": "assets/images/destinations/popular_destinations/dubaipop.jpg",
        "title": "Dubai",
        "subtitle": "UAE",
      },
      {
        "image": "assets/images/destinations/popular_destinations/romepop.jpg",
        "title": "Rome",
        "subtitle": "Italy",
      },
      {
        "image": "assets/images/destinations/popular_destinations/balipop.jpg",
        "title": "Bali",
        "subtitle": "Indonesia",
      },
      {
        "image":
            "assets/images/destinations/popular_destinations/londonpop.jpg",
        "title": "London",
        "subtitle": "UK",
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Popular Destinations",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),

          SizedBox(
            height: 240,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: places.length,
              itemBuilder: (context, index) {
                final place = places[index];

                return Container(
                  width: 180,
                  margin: const EdgeInsets.only(left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 IMAGE CARD ONLY
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          place["image"]!,
                          height: 160,
                          width: 180,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 TEXT OUTSIDE CARD
                      Text(
                        place["title"]!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        place["subtitle"]!,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
