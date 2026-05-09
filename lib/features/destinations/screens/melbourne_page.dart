import 'package:travel_mate/features/booking/booking_summary.dart';
import 'package:flutter/material.dart';
import 'package:travel_mate/core/state/currency_controller.dart';
import 'package:travel_mate/core/constants/currency_list.dart';
import 'package:travel_mate/core/utils/currency_helper.dart';

class MelbournePage extends StatefulWidget {
  const MelbournePage({super.key});

  @override
  State<MelbournePage> createState() => _MelbournePageState();
}

class _MelbournePageState extends State<MelbournePage> {

  DateTime selectedDate = DateTime.now();

  int adults = 1;
  int children = 0;
  int infants = 0;

  double pricePerPerson = 4947.5;

  double get totalPrice => (adults + children) * pricePerPerson;

  /// 🔥 CALENDAR
  void _openCalendar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SizedBox(
          height: 400,
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Text("Select Date",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),

              Expanded(
                child: CalendarDatePicker(
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                  onDateChanged: (date) {
                    setState(() => selectedDate = date);
                  },
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Done"),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🔥 PARTICIPANTS
  void _openParticipantsSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  _counter("Adult", adults, (v) {
                    if (v >= 1) {
                      setModalState(() => adults = v);
                      setState(() {});
                    }
                  }),

                  _counter("Child", children, (v) {
                    if (v >= 0) {
                      setModalState(() => children = v);
                      setState(() {});
                    }
                  }),

                  _counter("Infant", infants, (v) {
                    if (v >= 0) {
                      setModalState(() => infants = v);
                      setState(() {});
                    }
                  }),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Select"),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _counter(String title, int value, Function(int) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => onChanged(value - 1),
            ),
            Text("$value"),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => onChanged(value + 1),
            ),
          ],
        ),
      ],
    );
  }

  Widget _box(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text),
          Icon(icon),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [

          /// 🔥 HERO
          Stack(
            children: [
              Image.asset(
                                "assets/images/destinations/popular_destinations/melbournepop.jpg",
                height: 280,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Container(
                height: 280,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              Positioned(
                top: 40,
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                ),
              ),

              Positioned(
                top: 45,
                right: 16,
                child: ValueListenableBuilder(
                  valueListenable: CurrencyController.selectedCurrency,
                  builder: (context, value, _) {
                    return DropdownButton<String>(
                      value: value,
                      dropdownColor: Colors.black,
                      style: const TextStyle(color: Colors.white),
                      underline: const SizedBox(),
                      items: currencies.map((e) {
                        return DropdownMenuItem(value: e, child: Text(e));
                      }).toList(),
                      onChanged: (newValue) {
                        CurrencyController.selectedCurrency.value = newValue!;
                      },
                    );
                  },
                ),
              ),

              const Positioned(
                bottom: 70,
                left: 16,
                child: Text(
                  "Melbourne",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          /// 🔥 CONTENT
          Container(
            color: Colors.grey[100],
            child: Column(
              children: [

                const SizedBox(height: 10),

                _experienceCard(),

                /// 🔥 DATE
                GestureDetector(
                  onTap: _openCalendar,
                  child: _box(
                    "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    Icons.calendar_today,
                  ),
                ),

                /// 🔥 PARTICIPANTS
                GestureDetector(
                  onTap: _openParticipantsSheet,
                  child: _box(
                    "$adults Adult, $children Child, $infants Infant",
                    Icons.person,
                  ),
                ),

                /// 🔥 PRICE
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Price"),
                      ValueListenableBuilder(
                    valueListenable: CurrencyController.selectedCurrency,
                    builder: (context, currency, _) {

                      double converted = convertCurrency(totalPrice, currency);

                      return Text(
                        "$currency ${converted.toStringAsFixed(2)}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      );
                    },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 55),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingSummaryPage(
                            title: "Multicultural Markets of Melbourne Tour",
                            price: pricePerPerson,
                            date: selectedDate,
                            adults: adults,
                            children: children,
                            infants: infants,
                          ),
                        ),
                      );
                    },
                    child: const Text("Proceed to Booking"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _experienceCard() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                "assets/images/destinations/popular_destinations/market.jpg",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Text("Multicultural Markets of Melbourne Tour",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text("INR 4947.5 / Person"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
