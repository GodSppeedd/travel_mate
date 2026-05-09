import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:travel_mate/features/about/about_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel_mate/features/membership/bb_pass_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            /// 🔹 Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// Close Button
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Profile Avatar
                    const CircleAvatar(
                      radius: 32,
                      backgroundColor: Color(0xFFB87333),
                      child: Icon(Icons.person, color: Colors.white, size: 28),
                    ),

                    const SizedBox(height: 20),
                    Text(
                      FirebaseAuth.instance.currentUser?.displayName ??
                          FirebaseAuth.instance.currentUser?.email ??
                          FirebaseAuth.instance.currentUser?.phoneNumber ??
                          "Guest",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    /// Menu Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          children: [
                            /// Login Header
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: const BoxDecoration(
                                color: Color(0xFF1E2E7A),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  "Login / Register",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            _drawerItem(
                              Icons.person_outline,
                              "About Us",
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const AboutScreen(),
                                  ),
                                );
                              },
                            ),
                            _divider(),

                            _drawerItem(
                              Icons.workspace_premium,
                              "BB-Pass Membership",
                              iconColor: Colors.amber,
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const BBPassScreen(),
                                  ),
                                );
                              },
                            ),

                            _divider(),
                            _drawerItem(
                              Icons.public,
                              "Contact Us",
                              onTap: () => Navigator.pop(context),
                            ),
                            _divider(),

                            _drawerItem(
                              Icons.help_outline,
                              "Help",
                              onTap: () => Navigator.pop(context),
                            ),
                            _divider(),

                            _drawerItem(
                              Icons.work_outline,
                              "Manage Booking",
                              onTap: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            GestureDetector(
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pop(context); // close drawer
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(
                  "assets/images/logos/logo.svg",
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Drawer Item
  Widget _drawerItem(
    IconData icon,
    String title, {
    VoidCallback? onTap,
    Color iconColor = Colors.grey,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 14),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  /// Divider
  Widget _divider() {
    return Divider(height: 1, color: Colors.grey.shade300);
  }
}
