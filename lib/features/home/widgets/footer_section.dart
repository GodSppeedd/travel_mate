import 'package:flutter/material.dart'; ////////

import 'package:travel_mate/core/navigation/app_navigation.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Expert Row
          Row(
            children: const [
              Icon(Icons.headset_mic, color: Colors.black54),
              SizedBox(width: 10),
              Text(
                "Speak to our expert  +91 12345 67890",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(),

          /// Links
          const SizedBox(height: 15),
          Wrap(
            spacing: 40,
            runSpacing: 10,
            children: [
              const Text("Experiences"),
              const Text("Hotels"),
              InkWell(
                onTap: () => AppNavigation.goToBBPass(context),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    "BB-Pass Membership",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

              InkWell(
                onTap: () => AppNavigation.goToAbout(context),

                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    "About Us",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

              const Text("Contact Us"),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(),

          /// Social + Mobile Apps
          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Social
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Follow us",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Icon(Icons.camera_alt_outlined),
                      SizedBox(width: 15),
                      Icon(Icons.facebook),
                      SizedBox(width: 15),
                      Icon(Icons.close), // X
                    ],
                  ),
                ],
              ),

              /// Mobile Apps
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Mobile Apps",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Icon(Icons.apple),
                      SizedBox(width: 20),
                      Icon(Icons.android),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 25),
          const Divider(),

          /// Newsletter
          const SizedBox(height: 15),

          const Text(
            "Newsletter",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Subscribe to the newsletter and stay up to date",
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Enter your email id",
                    filled: true,
                    fillColor: const Color(0xFFF4F4F4),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                "Send",
                style: TextStyle(
                  color: Color(0xFFFF6B00),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          /// Bottom Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF2F4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              children: [
                Text("Terms & Conditions | Privacy Policy"),
                SizedBox(height: 5),
                Text(
                  "© The Bookingbash 2026. All Rights Reserved.",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
