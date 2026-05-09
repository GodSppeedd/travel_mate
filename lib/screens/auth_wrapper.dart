import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:travel_mate/core/services/auth_service.dart';
import 'package:travel_mate/features/home/home_screen.dart';
import 'package:travel_mate/screens/auth_flow_screens.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  static final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        // 🔥 While checking auth → show splash
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashView();
        }

        // 🔥 If logged in → Home
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // 🔥 If not logged in → Auth flow
        return const AuthFlowScreen();
      },
    );
  }
}

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 245, 246, 248),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/images/logos/mainbb.svg', width: 180),
            SizedBox(height: 16),

            Text(
              'Explore • Book • Travel',
              style: TextStyle(fontSize: 20, color: Colors.black54),
            ),

            SizedBox(height: 40),

            CircularProgressIndicator(color: Colors.black, strokeWidth: 2),
          ],
        ),
      ),
    );
  }
}
