import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:travel_mate/screens/auth_wrapper.dart';
import 'package:travel_mate/features/destinations/screens/experience_detail_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TripMateApp());
}

class TripMateApp extends StatelessWidget {
  const TripMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Booking Bash',

      theme: ThemeData(
        primaryColor: const Color(0xFF0A5EFF),
        fontFamily: 'Poppins',
      ),

      ///  KEEP THIS (LOGIN FLOW)
      home: const AuthWrapper(),

      ///  ADD THIS (NAVIGATION SYSTEM)
      routes: {
        '/detail': (context) {
          final data = ModalRoute.of(context)!.settings.arguments as Map;

          return ExperienceDetailPage(data: data);
        },
      },
    );
  }
}
