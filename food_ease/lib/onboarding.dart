import 'package:flutter/material.dart';
import 'package:food_ease/main_navigation.dart'; // ← Importez MainNavigation

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  List onboardingData = [
    {
      'title': 'Discover Restaurants Near You',
      'desc':
          'Browse hundreds of restaurants and cuisines in your area with just a few taps.',
      'button': 'Next',
      'image': 'assets/ob1.jpeg',
    },
    {
      'title': 'Order Your Favorite Meals Easily',
      'desc':
          'Explore detailed menus, special offers, and exclusive deals from top restaurants.',
      'button': 'Next',
      'image': 'assets/ob2.jpeg',
    },
    {
      'title': 'Fast Delivery to Your Door',
      'desc':
          'Get your food delivered quickly and safely, or choose pickup at your convenience.',
      'button': 'Next',
      'image': 'assets/ob3.jpeg',
    },
    {
      'title': 'Learn to Cook from Your Favorite Chefs',
      'desc':
          'Access exclusive video tutorials and recipes from professional chefs and restaurants.',
      'button': 'Next',
      'image': 'assets/ob4.jpeg',
    },
    {
      'title': 'Join as a Restaurant & Grow',
      'desc':
          'Are you a restaurant owner? Partner with us and reach thousands of hungry customers.',
      'button': 'Get Started',
      'image': 'assets/ob5.jpeg',
    },
  ];

  void _nextPage() {
    if (_currentPage < onboardingData.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // 🔥 REMPLACEZ Homepage par MainNavigation
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigation()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        itemCount: onboardingData.length,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        itemBuilder: (context, index) {
          final data = onboardingData[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(data['image']!, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  data['title']!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  data['desc']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingData.length,
                    (dotIndex) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 6,
                      width: _currentPage == dotIndex ? 18 : 6,
                      decoration: BoxDecoration(
                        color: _currentPage == dotIndex
                            ? Colors.orange
                            : Colors.orange.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  child: Ink(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFF4D4D), Color(0xFFFFA726)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        data['button']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    _controller.animateToPage(
                      onboardingData.length - 1,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
