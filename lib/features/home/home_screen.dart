import 'package:flutter/material.dart';
import 'package:travel_mate/core/widgets/custom_app_bar.dart';
import 'package:travel_mate/core/widgets/custom_drawer.dart';
import 'package:travel_mate/features/home/widgets/experience_around_world.dart';
import 'widgets/scroll_video_section.dart';
//import 'widgets/hero_section.dart';
import 'widgets/featured_destinations.dart';
import 'widgets/search_section.dart';
import 'widgets/popular_destinations.dart';
import 'widgets/features_section.dart';
import 'widgets/app_download_section.dart';
import 'widgets/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCurrency = "INR";
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: CustomAppBar(
        onMenuTap: () {
          _scaffoldKey.currentState?.openDrawer();
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1️⃣ Video Section
              ScrollVideoSection(),
              const SizedBox(height: 16),

              // 2️⃣ Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SearchSection(),
              ),
              const SizedBox(height: 20),

              // 3️⃣ Featured
              FeaturedDestinations(),
              const SizedBox(height: 20),

              // 4️⃣ Top 50 Experiences
              ExperienceAroundWorld(),
              const SizedBox(height: 20),

              const PopularDestinations(),
              const SizedBox(height: 20),

              const FeaturesSection(),
              const SizedBox(height: 20),

              const AppDownloadSection(),
              const SizedBox(height: 20),

              const CustomFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
