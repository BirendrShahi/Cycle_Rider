import 'package:flutter/material.dart';

import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;

  final List<Map<String, dynamic>> pages = [
    {
      'icon': Icons.directions_bike,
      'title': 'Welcome to Cycle Rider',
      'description': 'Discover new cycling experiences and enjoy every ride.',
    },
    {
      'icon': Icons.map,
      'title': 'Explore New Routes',
      'description':
          'Find interesting cycling routes in cities, hills and mountains.',
    },
    {
      'icon': Icons.location_on,
      'title': 'Track Your Rides',
      'description': 'Track your cycling journey and monitor your progress.',
    },
  ];

  void nextPage() {
    if (currentPage < 2) {
      setState(() {
        currentPage++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            Icon(pages[currentPage]['icon'], size: 130, color: Colors.green),

            const SizedBox(height: 40),

            Text(
              pages[currentPage]['title'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Text(
              pages[currentPage]['description'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.all(5),
                  width: currentPage == index ? 25 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == index ? Colors.green : Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text(currentPage == 2 ? 'Get Started' : 'Next'),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
