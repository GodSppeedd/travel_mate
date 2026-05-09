import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppDownloadSection extends StatelessWidget {
  const AppDownloadSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFEFF2F4), // light grey background
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Heading
          const Text(
            "A world of attractions, just one tap away.",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Book smarter, travel better. Download the BookingBash app for exclusive deals and instant ticketing!",
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),

          const SizedBox(height: 20),

          /// QR + Store Buttons
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// QR Column
              Column(
                children: [
                  Image.asset(
                    "assets/images/appdownload/bb_qr_code.jpeg",
                    height: 80,
                  ),
                  const SizedBox(height: 12),
                  Image.asset(
                    "assets/images/appdownload/bb_qr_code2.jpeg",
                    height: 80,
                  ),
                ],
              ),

              const SizedBox(width: 20),

              /// Store Buttons
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    "assets/images/app_download/applestore.svg",
                    height: 70,
                  ),
                  const SizedBox(height: 18),
                  SvgPicture.asset(
                    "assets/images/app_download/playstore.svg",
                    height: 70,
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// Phone Mockup
          Center(
            child: SvgPicture.asset(
              "assets/images/app_download/mobilepng.png",
              height: 150,
            ),
          ),
        ],
      ),
    );
  }
}
