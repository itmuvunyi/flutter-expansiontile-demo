import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental Guide',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const RentalGuideScreen(),
    );
  }
}

class RentalGuideScreen extends StatelessWidget {
  const RentalGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Car Rental Guide'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          Card(
            child: ExpansionTile(
              title: Text("How do I choose a rental car?"),
              iconColor: Colors.blue,
              collapsedIconColor: Colors.grey,
              childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Text(
                  "Think about your trip purpose. "
                  "If you are traveling alone or in a city, an economy car is a great choice. "
                  "If you are traveling with family or on rough roads, an SUV offers more comfort and space.",
                ),
              ],
            ),
          ),

          SizedBox(height: 8),

          Card(
            child: ExpansionTile(
              title: Text("What should I check before renting a car?"),
              iconColor: Colors.blue,
              collapsedIconColor: Colors.grey,
              childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Text(
                  "Check the rental price, insurance coverage, fuel policy, mileage limits, and the car's condition before driving away.",
                ),
              ],
            ),
          ),

          SizedBox(height: 8),

          Card(
            child: ExpansionTile(
              title: Text("How can I avoid extra rental costs?"),
              iconColor: Colors.blue,
              collapsedIconColor: Colors.grey,
              childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Text(
                  "Return the car on time, refill the fuel if required, avoid damages, and read the rental agreement carefully to avoid hidden fees.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
