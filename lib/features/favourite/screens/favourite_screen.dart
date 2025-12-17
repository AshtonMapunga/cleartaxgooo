import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final List<FavoriteItem> _favorites = [
    FavoriteItem(
      title: 'Cheesy Blast Burger',
      price: '\$12.99',
      rating: 4.8,
      deliveryTime: '20-30 min',
      icon: FontAwesomeIcons.burger,
      color: Colors.orange,
      restaurant: 'Burger Kingdom',
      isAvailable: true,
      category: '🍔 Burgers',
    ),
    FavoriteItem(
      title: 'Dragon Roll Sushi',
      price: '\$18.50',
      rating: 4.9,
      deliveryTime: '30-40 min',
      icon: FontAwesomeIcons.fish,
      color: Colors.blue,
      restaurant: 'Sushi Palace',
      isAvailable: true,
      category: '🍣 Sushi',
    ),
    FavoriteItem(
      title: 'Pepperoni Pizza',
      price: '\$15.99',
      rating: 4.7,
      deliveryTime: '25-35 min',
      icon: FontAwesomeIcons.pizzaSlice,
      color: Colors.red,
      restaurant: 'Pizza Paradise',
      isAvailable: false,
      category: '🍕 Pizza',
    ),
    FavoriteItem(
      title: 'Choco Lava Cake',
      price: '\$8.99',
      rating: 4.9,
      deliveryTime: '15-25 min',
      icon: FontAwesomeIcons.cakeCandles,
      color: Colors.pink,
      restaurant: 'Sweet Dreams',
      isAvailable: true,
      category: '🍦 Desserts',
    ),
    FavoriteItem(
      title: 'Rainbow Smoothie Bowl',
      price: '\$10.50',
      rating: 4.6,
      deliveryTime: '20-30 min',
      icon: FontAwesomeIcons.bowlFood,
      color: Colors.green,
      restaurant: 'Healthy Bites',
      isAvailable: true,
      category: '🥗 Healthy',
    ),
    FavoriteItem(
      title: 'BBQ Chicken Wings',
      price: '\$13.99',
      rating: 4.5,
      deliveryTime: '25-35 min',
      icon: FontAwesomeIcons.drumstickBite,
      color: Colors.brown,
      restaurant: 'Wing World',
      isAvailable: true,
      category: '🍗 Chicken',
    ),
  ];

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Available', 'Burgers', 'Pizza', 'Sushi', 'Desserts'];

  @override
  Widget build(BuildContext context) {
    final filteredFavorites = _filterFavorites();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            pinned: true,
            expandedHeight: 180,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.pink.shade100, Colors.orange.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pink.withOpacity(0.2),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.favorite,
                              color: Colors.pink,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Heart Food',
                                  style: GoogleFonts.lilitaOne(
                                    fontSize: 28,
                                    color: Colors.pink[800],
                                  ),
                                ),
                                Text(
                                  'Your loved foods are saved here!',
                                  style: GoogleFonts.poppins(
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),


          // Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: _selectedFilter == filter,
                      onSelected: (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                      backgroundColor: Colors.white,
                      selectedColor: Colors.pink.withOpacity(0.2),
                      labelStyle: GoogleFonts.poppins(
                        color: _selectedFilter == filter ? Colors.pink : Colors.grey[600],
                        fontWeight: _selectedFilter == filter ? FontWeight.bold : FontWeight.normal,
                      ),
                      checkmarkColor: Colors.pink,
                    ),
                  );
                },
              ),
            ),
          ),

          // Empty State
          if (filteredFavorites.isEmpty)
            SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.pink.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      size: 80,
                      color: Colors.pink,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'No favorites yet!',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Tap the ❤️ on any food item to add it here!',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.restaurant_menu),
                    label: Text(
                      'Explore Foods',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            // Favorites Grid
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = filteredFavorites[index];
                    return _buildFavoriteCard(item, context);
                  },
                  childCount: filteredFavorites.length,
                ),
              ),
            ),
        ],
      ),
    );
  }


  Widget _buildFavoriteCard(FavoriteItem item, BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Food Image/Icon
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: FaIcon(
                        item.icon,
                        size: 60,
                        color: item.color,
                      ),
                    ),
                    if (!item.isAvailable)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Unavailable',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              
              // Food Details
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    
                    // Food Title
                    Text(
                      item.title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    
                    // Restaurant Name
                    Text(
                      item.restaurant,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                   
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.price,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: item.isAvailable ? Colors.pink : Colors.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.shopping_cart, size: 18, color: Colors.white),
                            onPressed: item.isAvailable
                                ? () {
                                    _reorderItem(item);
                                  }
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Remove Favorite Button
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 5,
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.pink, size: 20),
              onPressed: () {
                _removeFavorite(item);
              },
            ),
          ),
        ),
      ],
    );
  }

  List<FavoriteItem> _filterFavorites() {
    if (_selectedFilter == 'All') return _favorites;
    if (_selectedFilter == 'Available') {
      return _favorites.where((item) => item.isAvailable).toList();
    }
    return _favorites
        .where((item) => item.category.contains(_selectedFilter))
        .toList();
  }

  void _removeFavorite(FavoriteItem item) {
    setState(() {
      _favorites.remove(item);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Removed "${item.title}" from favorites'),
          backgroundColor: Colors.pink,
          action: SnackBarAction(
            label: 'Undo',
            textColor: Colors.white,
            onPressed: () {
              setState(() {
                _favorites.insert(0, item);
              });
            },
          ),
        ),
      );
    });
  }

  void _removeAllFavorites() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Clear All Favorites?',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to remove all ${_favorites.length} items from your favorites?',
          style: GoogleFonts.poppins(),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: GoogleFonts.poppins()),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _favorites.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('All favorites cleared'),
                  backgroundColor: Colors.pink,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              foregroundColor: Colors.white,
            ),
            child: Text('Clear All', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _reorderItem(FavoriteItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "${item.title}" to cart!'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'View Cart',
          onPressed: () {},
        ),
      ),
    );
  }

  void _reorderAll() {
    final availableItems = _favorites.where((item) => item.isAvailable).length;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $availableItems items to cart!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class FavoriteItem {
  final String title;
  final String price;
  final double rating;
  final String deliveryTime;
  final IconData icon;
  final Color color;
  final String restaurant;
  final bool isAvailable;
  final String category;

  FavoriteItem({
    required this.title,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    required this.icon,
    required this.color,
    required this.restaurant,
    required this.isAvailable,
    required this.category,
  });
}