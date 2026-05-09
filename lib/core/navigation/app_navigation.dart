import 'package:flutter/material.dart';
import 'package:travel_mate/features/membership/bb_pass_screen.dart';
import 'package:travel_mate/features/about/about_screen.dart';

class AppNavigation {
  static void goToBBPass(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BBPassScreen()),
    );
  }

  static void goToAbout(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutScreen()),
    );
  }
}
