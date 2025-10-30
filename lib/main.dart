import 'package:flutter/material.dart';

void main() {
  runApp(const PetDayCareApp());
}

class PetDayCareApp extends StatelessWidget {
  const PetDayCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Day Care',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.blueAccent,
        fontFamily: 'Arial',
      ),
      home: const DayCareScreen(),
    );
  }
}

class DayCareScreen extends StatelessWidget {
  const DayCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Stack(
              children: [
                Image.network(
                  'https://www.shutterstock.com/image-photo/young-smiling-happy-cheerful-owner-600w-2397244269.jpg', // Replace with your image URL
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  right: 12,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _roundIcon(Icons.arrow_back, () {}),
                      _roundIcon(Icons.edit, () {}),
                    ],
                  ),
                ),
              ],
            ),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTab("PawPrints", false),
                  _buildTab("Night Stay", true),
                  _buildTab("Customers", false),
                ],
              ),
            ),

            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  color: Colors.blue.shade50, // Light blue background for card
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.pets,
                                  color: Colors.blueAccent, size: 24),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Day Care",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Offer daytime care services for pets",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            const Icon(Icons.check_circle,
                                color: Colors.green, size: 24),
                          ],
                        ),

                        const SizedBox(height: 18),
                        const Text(
                          "What's Included in your price?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Service tags - Blue with light blue text
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildServiceTag("Give Medicines"),
                            _buildServiceTag("Feeding"),
                            _buildServiceTag("Bath & Dry"),
                            _buildServiceTag("Out Door Walks"),
                            _buildServiceTag("Massage"),
                            _buildServiceTag("Bath"),
                            _buildServiceTag("Massage"),
                            _buildServiceTag("Massage"),
                          ],
                        ),

                        const SizedBox(height: 25),
                        const Text(
                          "What is your price per night?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 10),

                        _buildPriceRow("Price Per Night *", "14", "CHF"),
                        _buildPriceRow("Pawfront Fees & Taxes", "2", "CHF"),
                        _buildPriceRow("You will receive", "12", "CHF"),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Bottom navigation
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Icon(Icons.home_outlined, color: Colors.grey),
                  Icon(Icons.pets, color: Colors.blue),
                  Icon(Icons.calendar_today_outlined, color: Colors.grey),
                  Icon(Icons.account_balance_wallet_outlined, color: Colors.grey),
                  Icon(Icons.chat_bubble_outline, color: Colors.grey),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----- Reusable widgets -----

  Widget _roundIcon(IconData icon, VoidCallback onPressed) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: 20,
      child: IconButton(
        icon: Icon(icon, color: Colors.black87, size: 20),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildTab(String text, bool active) {
    return Column(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: active ? Colors.black : Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        if (active)
          Container(
            width: 40,
            height: 3,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
      ],
    );
  }

  Widget _buildServiceTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blueAccent, // Box blue
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFFE3F2FD), // very light blue text
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildPriceRow(String title, String value, String currency) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
          Container(
            width: 50,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            currency,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
