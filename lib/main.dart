import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Car Rental Guide"),
        ),
        body: const RentalGuide(),
      ),
    ),
  );
}

class RentalGuide extends StatelessWidget {
  const RentalGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ExpansionTile(
          iconColor: Colors.blue,
          collapsedIconColor: Colors.grey,
          title: Text("How do I choose a rental car?"),
          children: [
            Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Think about your trip purpose. If you are traveling alone or in a city, a small economy car is enough. "
                "If you are traveling with family or on rough roads, an SUV is better. "
                "Always consider comfort, fuel cost, and distance before choosing.",
              ),
            ),
          ],
        ),

        ExpansionTile(
          title: Text("What should I check before renting a car?"),
          children: [
            Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Check the rental price, insurance coverage, fuel policy, and car condition. "
                "Always inspect the car for scratches or damage before driving. "
                "Make sure you understand the return time and extra charges.",
              ),
            ),
          ],
        ),

        ExpansionTile(
          title: Text("How can I avoid extra rental costs?"),
          children: [
            Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Return the car on time, refill fuel if required, and avoid damages. "
                "Read the rental agreement carefully to avoid hidden fees. "
                "Compare different providers before booking to get the best price.",
              ),
            ),
          ],
        ),
      ],
    );
  }
}