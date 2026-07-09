import 'package:flutter/material.dart';
import 'login_page.dart'; // Import the login page
import 'package:carousel_slider/carousel_slider.dart';

class IndexPage extends StatelessWidget {
  // Local asset paths for the carousel
  final List<String> imagePaths = [
    'assets/image3.jpeg',
    'assets/image4.jpg','assets/image5.jpeg','assets/image6.webp'
  ];

   IndexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          // Carousel Slider as the background
          CarouselSlider(
            options: CarouselOptions(
              height: double.infinity, // Full-screen height
              autoPlay: true,
              viewportFraction: 1.0, // Occupy the full width of the screen
              enableInfiniteScroll: true,
              autoPlayInterval: const Duration(seconds: 3),
            ),
            items: imagePaths.map((imagePath) {
              return Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(imagePath), // Use AssetImage
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
          // Centered Text
          Center(
            child: Text(
              'Welcome to TCE Hostel',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: const Offset(2, 2),
                    blurRadius: 5.0,
                    color: Colors.black.withOpacity(0.5),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Login button at the top-right corner
          Positioned(
            top: 30,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Blue button background
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text(
                'Login',
                style: TextStyle(color: Colors.black), // Black button text
              ),
            ),
          ),
        ],
      ),
    );
  }
}
