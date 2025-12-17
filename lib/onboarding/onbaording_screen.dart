// onboarding_screen.dart
import 'package:ehailing/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Discover Delicious Food',
      description: 'Explore a wide variety of cuisines from top restaurants near you',
      image: '🥘',
      color: Colors.orange,
      bgColor: Colors.orange.withOpacity(0.1),
    ),
    OnboardingPage(
      title: 'Fast Delivery',
      description: 'Get your food delivered fresh and hot to your doorstep in minutes',
      image: '🚚',
      color: Colors.green,
      bgColor: Colors.green.withOpacity(0.1),
    ),
    OnboardingPage(
      title: 'Easy Ordering',
      description: 'Order with just a few taps and track your delivery in real-time',
      image: '📱',
      color: Colors.blue,
      bgColor: Colors.blue.withOpacity(0.1),
    ),
    OnboardingPage(
      title: 'Ready to Eat?',
      description: 'Let\'s satisfy your cravings with delicious food!',
      image: '🍽️',
      color: Colors.red,
      bgColor: Colors.red.withOpacity(0.1),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    _navigateToHome();
                  },
                  child: Text(
                    'Skip',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              
              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildPage(_pages[index]);
                  },
                ),
              ),
              
              // Page Indicator
              SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: _pages[_currentPage].color,
                  dotColor: Colors.grey[300]!,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 8,
                  expansionFactor: 3,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Next/Get Started Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < _pages.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      _navigateToHome();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _pages[_currentPage].color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                    shadowColor: _pages[_currentPage].color.withOpacity(0.3),
                  ),
                  child: Text(
                    _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Animated Emoji/Image Container
        Container(
          width: 200,
          height: 200,
          margin: const EdgeInsets.only(bottom: 40),
          decoration: BoxDecoration(
            color: page.bgColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              page.image,
              style: const TextStyle(fontSize: 100),
            ),
          ),
        ),
        
        // Title
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.grey[900],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Description
        Text(
          page.description,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 16,
            height: 1.5,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  void _navigateToHome() {
    // Save onboarding status
    // You can use SharedPreferences or similar for persistence
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String image;
  final Color color;
  final Color bgColor;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.image,
    required this.color,
    required this.bgColor,
  });
}