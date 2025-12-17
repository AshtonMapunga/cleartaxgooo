import 'package:ehailing/components/food_card.dart';
import 'package:ehailing/components/navigation_bar.dart';
import 'package:ehailing/components/side_bar.dart';
import 'package:ehailing/features/favourite/screens/favourite_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    _buildHomeContent(),
    _buildFavoritesScreen(),
    _buildOrdersScreen(),
    _buildProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.orange),
          onPressed: () => _scaffoldKey.currentState!.openDrawer(),
        ),
        title: Row(
          children: [
            // Image.asset(
            //   'assets/images/pizza.png',
            //   height: 32,
            //   width: 32,
            // ),
            // const SizedBox(width: 8),
            Text(
              'Ehailing',
              style: GoogleFonts.lilitaOne(
                color: Colors.orange,
                fontSize: 28,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Badge(
              label: const Text('3'),
              child: const Icon(Icons.shopping_cart, color: Colors.orange),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: SideDrawer(),
      body: _screens[_currentIndex],
      bottomNavigationBar: FunnyNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  static Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Text(
            'Hungry? 😋',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange[800],
            ),
          ),
          Text(
            'Let\'s feed your cravings!',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 20),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search "burger", "pizza", "sushi"...',
                      hintStyle: GoogleFonts.poppins(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.mic, color: Colors.orange),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Categories
          Text(
            'Categories',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCategory('🍔', 'Burgers', Colors.orange),
                _buildCategory('🍕', 'Pizza', Colors.red),
                _buildCategory('🍣', 'Sushi', Colors.blue),
                _buildCategory('🍦', 'Desserts', Colors.pink),
                _buildCategory('☕', 'Coffee', Colors.brown),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Popular Items
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '🔥 Popular Now',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'See All',
                  style: GoogleFonts.poppins(color: Colors.orange),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            children: const [
              FoodCard(
                title: 'Cheesy  Burger',
                price: '\$12.99',
                rating: 4.8,
                icon: FontAwesomeIcons.burger,
                color: Colors.orange,
              ),
              FoodCard(
                title: 'Dragon Roll Sushi',
                price: '\$18.50',
                rating: 4.9,
                icon: FontAwesomeIcons.fish,
                color: Colors.blue,
              ),
              FoodCard(
                title: 'Pepperoni Pizza',
                price: '\$15.99',
                rating: 4.7,
                icon: FontAwesomeIcons.pizzaSlice,
                color: Colors.red,
              ),
              FoodCard(
                title: 'Choco Lava Cake',
                price: '\$8.99',
                rating: 4.9,
                icon: FontAwesomeIcons.cakeCandles,
                color: Colors.pink,
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildCategory(String emoji, String name, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 30),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ],
      ),
    );
  }

  static Widget _buildFavoritesScreen() {
    return FavoritesScreen();
  }

  static Widget _buildOrdersScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.local_shipping, size: 100, color: Colors.green),
          const SizedBox(height: 20),
          Text(
            'Your Food Journey',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Track your delicious deliveries!',
            style: GoogleFonts.poppins(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  static Widget _buildProfileScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400'),
          ),
          const SizedBox(height: 20),
          Text(
            'Foodie Explorer',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Ready for your next food adventure?',
            style: GoogleFonts.poppins(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}