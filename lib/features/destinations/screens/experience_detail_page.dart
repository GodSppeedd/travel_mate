import 'package:flutter/material.dart';

class ExperienceDetailPage extends StatefulWidget {
  final Map data;

  const ExperienceDetailPage({super.key, required this.data});

  @override
  State<ExperienceDetailPage> createState() => _ExperienceDetailPageState();
}

class _ExperienceDetailPageState extends State<ExperienceDetailPage> {
  bool readMore = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return Scaffold(
      bottomNavigationBar: _bottomBar(data),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔥 IMAGE HEADER + ICONS
            Stack(
              children: [
                Image.asset(
                  data["image"],
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: 40,
                  left: 16,
                  child: _circleIcon(Icons.arrow_back, () {
                    Navigator.pop(context);
                  }),
                ),

                Positioned(
                  top: 40,
                  right: 16,
                  child: Row(
                    children: [
                      _circleIcon(Icons.favorite_border, () {}),
                      const SizedBox(width: 10),
                      _circleIcon(Icons.share, () {}),
                    ],
                  ),
                ),
              ],
            ),

            /// 🔥 TITLE
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                data["title"],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// 🔥 FEATURES
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _feature("Local English-speaking guide"),
                  _feature("Famous Melbourne coffee"),
                  _feature("Variety of curated food tastings"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            /// 🔥 DESCRIPTION BOX
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      readMore
                          ? "Full long description of Melbourne tour..."
                          : "On this tour, we'll celebrate the local foodie culture...",
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          readMore = !readMore;
                        });
                      },
                      child: Text(readMore ? "Read Less" : "Read More"),
                    ),
                  ],
                ),
              ),
            ),

            /// 🔥 CANCELLATION BOX
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "✔ Free cancellation up to 24 hours before activity.",
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔥 DATE + PARTICIPANTS
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _inputBox("17 Mar 2026", Icons.calendar_today),
                    const SizedBox(height: 10),
                    _inputBox("1 Adult", Icons.person),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text("Check Availability"),
                    ),
                  ],
                ),
              ),
            ),

            /// 🔥 ACCORDIONS
            _accordion("What's included"),
            _accordion("What's excluded"),
            _accordion("Cancellation policy"),

            const SizedBox(height: 20),

            /// 🔥 WHY BOOKING BASH
            _whySection(),

            const SizedBox(height: 20),

            /// 🔥 NEED HELP
            _helpSection(),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  /// 🔥 WIDGETS

  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  static Widget _feature(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(Icons.check, size: 16),
          SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _inputBox(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text), Icon(icon)],
      ),
    );
  }

  Widget _accordion(String title) {
    return ExpansionTile(
      title: Text(title),
      children: const [
        Padding(padding: EdgeInsets.all(12), child: Text("Details here...")),
      ],
    );
  }

  Widget _whySection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Why Booking Bash?",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text("✔ Instant Bookings"),
          Text("✔ Best Price Guarantee"),
          Text("✔ Secure Payments"),
          Text("✔ 24/7 Support"),
        ],
      ),
    );
  }

  Widget _helpSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          Text("Need Assistance?"),
          SizedBox(height: 10),
          Text("+971 4 834 8696"),
        ],
      ),
    );
  }

  Widget _bottomBar(Map data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "INR ${data["price"]}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text("Check Availability"),
          ),
        ],
      ),
    );
  }
}
