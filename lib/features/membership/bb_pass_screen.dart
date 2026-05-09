import 'package:flutter/material.dart';

class BBPassScreen extends StatefulWidget {
  const BBPassScreen({super.key});

  @override
  State<BBPassScreen> createState() => _BBPassScreenState();
}

class _BBPassScreenState extends State<BBPassScreen> {
  int? selectedPlan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "BB-Pass Membership",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Top Header
            const SizedBox(height: 10),
            Center(
              child: Column(
                children: const [
                  Icon(Icons.workspace_premium, size: 50, color: Colors.black),
                  SizedBox(height: 10),
                  Text(
                    "Subscribe once. Enjoy benefits every time.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// 🔹 Visa Free Plan Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: Column(
                children: [
                  const Text(
                    "Join Free Plan for free",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text("Valid for 30 Days"),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.orange.shade400),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Activate Offer",
                        style: TextStyle(color: Colors.orange),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Choose your plan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🔹 Plans
            _planCard(
              index: 0,
              title: "Feb Plan",
              duration: "30 Days",
              price: "INR 12330.06",
              color: Colors.green,
            ),

            _planCard(
              index: 1,
              title: "Three Month",
              duration: "90 Days",
              price: "INR 49320.24",
              color: Colors.deepPurple,
            ),

            _planCard(
              index: 2,
              title: "Yearly Plan",
              duration: "1 Year",
              price: "INR 221941.1",
              color: Colors.red,
            ),

            const SizedBox(height: 30),

            /// 🔹 FAQ
            const Text(
              "Frequently asked questions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            _faqItem("Who can be a Trip Master?"),
            _faqItem("What qualities make a great Trip Master?"),
            _faqItem("Can I apply without travel experience?"),
            _faqItem("How do I apply?"),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// 🔹 Plan Card Widget
  Widget _planCard({
    required int index,
    required String title,
    required String duration,
    required String price,
    required Color color,
  }) {
    final bool isSelected = selectedPlan == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPlan = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 8),
                Text(duration),
              ],
            ),
            Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  /// 🔹 FAQ Expansion
  Widget _faqItem(String title) {
    return ExpansionTile(
      title: Text(title),
      children: const [
        Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            "This is placeholder answer. You can update with real content.",
          ),
        ),
      ],
    );
  }
}
