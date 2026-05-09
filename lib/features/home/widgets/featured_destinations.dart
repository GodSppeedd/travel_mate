import 'package:flutter/material.dart';
import 'destination_card.dart';
import 'package:travel_mate/features/destinations/screens/australia_page.dart';

class FeaturedDestinations extends StatelessWidget {
  const FeaturedDestinations({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController controller = ScrollController();

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + View All
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Explore Destinations",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "View all >",
                  style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 280,
            child: ListView(
              controller: controller,
              scrollDirection: Axis.horizontal,
              children: [
                const SizedBox(width: 16),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/argentina.jpeg",
                  place: "Argentina",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AustraliaPage(),
                      ),
                    );
                  },
                  child: const DestinationCard(
                    imagepath:
                        "assets/images/destinations/featured_destinations/australia.jpeg",
                    place: "Australia",
                    isHorizontal: true,
                    showPrice: false,
                    showDescription: false,
                  ),
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/japan.jpeg",
                  place: "Japan",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/swiss.jpeg",
                  place: "Switzerland",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/italy.jpeg",
                  place: "Italy",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/france.jpeg",
                  place: "France",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/thailand.jpeg",
                  place: "Thailand",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/canada.jpeg",
                  place: "Canada",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/dubai.jpeg",
                  place: "UAE",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const DestinationCard(
                  imagepath:
                      "assets/images/destinations/featured_destinations/maldives.jpeg",
                  place: "Maldives",
                  isHorizontal: true,
                  showPrice: false,
                  showDescription: false,
                ),

                const SizedBox(width: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
