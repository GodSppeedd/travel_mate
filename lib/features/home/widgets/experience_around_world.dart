import 'package:flutter/material.dart';
import 'destination_card.dart';

class ExperienceAroundWorld extends StatelessWidget {
  const ExperienceAroundWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔥 Title + View All
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Epic Experiences, Worldwide",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () {
                    // TODO: Navigate to full grid page later
                  },
                  child: const Text(
                    "View all >",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 🔥 Horizontal Sliding List
          SizedBox(
            height: 300,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/harrypotter.jpeg",
                  place: "Harry Potter Studio Tour",
                  description: "Warner Bros Tour - London",
                  price: 14215,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/northernlights.jpeg",
                  place: "Northern Lights",
                  description: "Aurora Tour - Iceland",
                  price: 18500,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/dubai.jpeg",
                  place: "Desert Safari",
                  description: "Dune Bashing - Dubai",
                  price: 6500,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/santorini.jpg",
                  place: "Santorini Cruise",
                  description: "Sunset Boat Tour - Greece",
                  price: 21000,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/reefdiving.jpg",
                  place: "Great Barrier Reef",
                  description: "Scuba Diving - Australia",
                  price: 19500,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/hotairballon.jpeg",
                  place: "Hot Air Balloon",
                  description: "Cappadocia - Turkey",
                  price: 17000,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/safarikenya.jpg",
                  place: "Safari Adventure",
                  description: "Wildlife - Kenya",
                  price: 25000,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/trek.jpeg",
                  place: "Machu Picchu Trek",
                  description: "Inca Trail - Peru",
                  price: 28000,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/swisstrain.jpeg",
                  place: "Swiss Scenic Train",
                  description: "Alpine Journey",
                  price: 15000,
                  isHorizontal: true,
                ),

                DestinationCard(
                  imagepath:
                      "assets/images/destinations/epic_experience/niagrafallshelicopter.jpeg",
                  place: "Niagara Helicopter",
                  description: "Falls Aerial Tour",
                  price: 12000,
                  isHorizontal: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
