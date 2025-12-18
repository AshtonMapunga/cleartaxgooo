import 'package:ehailing/features/home/screens/tax_booking_homescreen.dart';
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
      title: 'Ride in Style',
      description: 'Book premium rides with just a few taps. Luxury cars, professional drivers.',
      image: '🚗',
      color: Colors.black,
      accentColor: Colors.amber,
      bgColor: Colors.black.withOpacity(0.05),
      icon: Icons.directions_car_filled_outlined,
    ),
    OnboardingPage(
      title: 'Real-Time Tracking',
      description: 'Track your ride in real-time. Know exactly when your driver will arrive.',
      image: '📍',
      color: Colors.black,
      accentColor: Colors.blue,
      bgColor: Colors.black.withOpacity(0.05),
      icon: Icons.location_on_outlined,
    ),
    OnboardingPage(
      title: 'Safe & Secure',
      description: 'Verified drivers, in-ride sharing, and 24/7 support for your safety.',
      image: '🛡️',
      color: Colors.black,
      accentColor: Colors.green,
      bgColor: Colors.black.withOpacity(0.05),
      icon: Icons.security_outlined,
    ),
    OnboardingPage(
      title: 'Ready to Ride?',
      description: 'Your luxury ride is just a tap away. Experience premium travel.',
      image: '👑',
      color: Colors.black,
      accentColor: Colors.redAccent,
      bgColor: Colors.black.withOpacity(0.05),
      icon: Icons.star_border_outlined,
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
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextButton(
                    onPressed: () {
                      _navigateToHome();
                    },
                    child: Text(
                      'Skip',
                      style: GoogleFonts.poppins(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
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
              
              const SizedBox(height: 30),
              
              // Page Indicator
              SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.black,
                  dotColor: Colors.grey[300]!,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 8,
                  expansionFactor: 3,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Next/Get Started Button
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black,
                      Colors.grey[900]!,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 1,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < _pages.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOutCubic,
                      );
                    } else {
                      _navigateToHome();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentPage == _pages.length - 1 ? 'Get Started' : 'Continue',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        _currentPage == _pages.length - 1 
                            ? Icons.arrow_forward_rounded 
                            : Icons.arrow_forward_ios_rounded,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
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
       
        const SizedBox(height: 40),
        
        Container(
          width: 220,
          height: 220,
          margin: const EdgeInsets.only(bottom: 40),
          decoration: BoxDecoration(
            color: page.bgColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: page.accentColor.withOpacity(0.1),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
            border: Border.all(
              color: page.accentColor.withOpacity(0.1),
              width: 2,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background pattern
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: page.accentColor.withOpacity(0.05),
                ),
              ),
              
              // Main emoji
              Text(
                page.image,
                style: const TextStyle(fontSize: 90),
              ),
              
              // Floating accent circles
              Positioned(
                top: 20,
                right: 20,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: page.accentColor.withOpacity(0.2),
                  ),
                ),
              ),
              Positioned(
                bottom: 30,
                left: 20,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: page.accentColor.withOpacity(0.15),
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Title with elegant styling
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            page.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.black,
              height: 1.2,
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Description with sophisticated styling
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            page.description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              height: 1.6,
              color: Colors.grey[700],
              letterSpacing: 0.3,
            ),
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
        builder: (context) => const TaxHomeScreen(),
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
  final Color accentColor;
  final Color bgColor;
  final IconData icon;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.image,
    required this.color,
    required this.accentColor,
    required this.bgColor,
    required this.icon,
  });
}