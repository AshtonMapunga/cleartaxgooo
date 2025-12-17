import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<FoodCategory> _categories = [
    FoodCategory(
      name: '🍔 Burgers',
      icon: FontAwesomeIcons.burger,
      color: Colors.orange,
      count: 24,
    ),
    FoodCategory(
      name: '🍕 Pizza',
      icon: FontAwesomeIcons.pizzaSlice,
      color: Colors.red,
      count: 18,
    ),
    FoodCategory(
      name: '🍣 Sushi',
      icon: FontAwesomeIcons.fish,
      color: Colors.blue,
      count: 32,
    ),
    FoodCategory(
      name: '🍝 Pasta',
      icon: FontAwesomeIcons.spaghettiMonsterFlying,
      color: Colors.yellow.shade700,
      count: 15,
    ),
    FoodCategory(
      name: '🍗 Chicken',
      icon: FontAwesomeIcons.drumstickBite,
      color: Colors.brown,
      count: 22,
    ),
    FoodCategory(
      name: '🥗 Healthy',
      icon: FontAwesomeIcons.leaf,
      color: Colors.green,
      count: 28,
    ),
    FoodCategory(
      name: '🍦 Desserts',
      icon: FontAwesomeIcons.iceCream,
      color: Colors.pink,
      count: 36,
    ),
    FoodCategory(
      name: '☕ Drinks',
      icon: FontAwesomeIcons.mugHot,
      color: Colors.brown.shade400,
      count: 42,
    ),
    FoodCategory(
      name: '🌯 Wraps',
      icon: FontAwesomeIcons.breadSlice,
      color: Colors.green.shade700,
      count: 19,
    ),
    FoodCategory(
      name: '🥐 Breakfast',
      icon: FontAwesomeIcons.bacon,
      color: Colors.amber.shade800,
      count: 27,
    ),
  ];

  final List<FoodItem> _allFoods = [
    FoodItem(
      name: 'Double Cheeseburger',
      description: 'Juicy beef patty with double cheese, lettuce, and special sauce',
      price: 14.99,
      rating: 4.8,
      prepTime: '15-20 min',
      restaurant: 'Burger King',
      isVegetarian: false,
      isSpicy: true,
      calories: 850,
      category: '🍔 Burgers',
      tags: ['Popular', 'Cheesy'],
      imageColor: Colors.orange,
    ),
    FoodItem(
      name: 'Rainbow Sushi Platter',
      description: 'Assorted fresh sushi with salmon, tuna, and avocado',
      price: 22.50,
      rating: 4.9,
      prepTime: '25-30 min',
      restaurant: 'Sushi Zen',
      isVegetarian: false,
      isSpicy: false,
      calories: 620,
      category: '🍣 Sushi',
      tags: ['Fresh', 'Premium'],
      imageColor: Colors.blue,
    ),
    FoodItem(
      name: 'Pepperoni Feast Pizza',
      description: 'Loaded with extra pepperoni and mozzarella cheese',
      price: 18.99,
      rating: 4.7,
      prepTime: '20-25 min',
      restaurant: 'Pizza Hut',
      isVegetarian: false,
      isSpicy: true,
      calories: 950,
      category: '🍕 Pizza',
      tags: ['Family Size', 'Cheesy'],
      imageColor: Colors.red,
    ),
    FoodItem(
      name: 'Chocolate Lava Cake',
      description: 'Warm chocolate cake with molten center, served with vanilla ice cream',
      price: 9.99,
      rating: 4.9,
      prepTime: '10-15 min',
      restaurant: 'Sweet Paradise',
      isVegetarian: true,
      isSpicy: false,
      calories: 450,
      category: '🍦 Desserts',
      tags: ['Sweet', 'Hot'],
      imageColor: Colors.pink,
    ),
    FoodItem(
      name: 'Grilled Chicken Salad',
      description: 'Fresh greens with grilled chicken, cherry tomatoes, and balsamic dressing',
      price: 13.99,
      rating: 4.5,
      prepTime: '10-15 min',
      restaurant: 'Healthy Bites',
      isVegetarian: false,
      isSpicy: false,
      calories: 320,
      category: '🥗 Healthy',
      tags: ['Healthy', 'Fresh'],
      imageColor: Colors.green,
    ),
    FoodItem(
      name: 'Iced Caramel Macchiato',
      description: 'Espresso with vanilla syrup, milk and caramel drizzle over ice',
      price: 5.99,
      rating: 4.6,
      prepTime: '5-10 min',
      restaurant: 'Coffee Corner',
      isVegetarian: true,
      isSpicy: false,
      calories: 180,
      category: '☕ Drinks',
      tags: ['Cold', 'Sweet'],
      imageColor: Colors.brown,
    ),
    FoodItem(
      name: 'Chicken Alfredo Pasta',
      description: 'Creamy Alfredo sauce with grilled chicken and parmesan',
      price: 16.50,
      rating: 4.7,
      prepTime: '20-25 min',
      restaurant: 'Italian Delight',
      isVegetarian: false,
      isSpicy: false,
      calories: 780,
      category: '🍝 Pasta',
      tags: ['Creamy', 'Italian'],
      imageColor: Colors.yellow.shade700,
    ),
    FoodItem(
      name: 'Spicy Chicken Wings',
      description: 'Crispy chicken wings with spicy buffalo sauce and ranch dip',
      price: 12.99,
      rating: 4.6,
      prepTime: '15-20 min',
      restaurant: 'Wing World',
      isVegetarian: false,
      isSpicy: true,
      calories: 680,
      category: '🍗 Chicken',
      tags: ['Spicy', 'Crispy'],
      imageColor: Colors.brown.shade600,
    ),
    FoodItem(
      name: 'Veggie Burrito Bowl',
      description: 'Rice, black beans, fresh veggies, guacamole, and salsa',
      price: 11.99,
      rating: 4.4,
      prepTime: '10-15 min',
      restaurant: 'Mexican Fiesta',
      isVegetarian: true,
      isSpicy: true,
      calories: 420,
      category: '🌯 Wraps',
      tags: ['Veg', 'Fresh'],
      imageColor: Colors.green.shade700,
    ),
    FoodItem(
      name: 'Full English Breakfast',
      description: 'Eggs, bacon, sausages, beans, mushrooms, and toast',
      price: 15.99,
      rating: 4.8,
      prepTime: '20-25 min',
      restaurant: 'Morning Glory',
      isVegetarian: false,
      isSpicy: false,
      calories: 920,
      category: '🥐 Breakfast',
      tags: ['Hearty', 'Classic'],
      imageColor: Colors.amber.shade800,
    ),
  ];

  String _selectedCategory = 'All';
  String _sortBy = 'Popular';
  bool _showVegetarianOnly = false;
  bool _showSpicyOnly = false;
  final TextEditingController _searchController = TextEditingController();

  List<FoodItem> get _filteredFoods {
    List<FoodItem> foods = List.from(_allFoods);

    // Search filter
    if (_searchController.text.isNotEmpty) {
      foods = foods.where((food) =>
          food.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          food.description.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          food.restaurant.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          food.category.toLowerCase().contains(_searchController.text.toLowerCase()))
          .toList();
    }

    // Category filter
    if (_selectedCategory != 'All') {
      foods = foods.where((food) => food.category == _selectedCategory).toList();
    }

    // Vegetarian filter
    if (_showVegetarianOnly) {
      foods = foods.where((food) => food.isVegetarian).toList();
    }

    // Spicy filter
    if (_showSpicyOnly) {
      foods = foods.where((food) => food.isSpicy).toList();
    }

    // Sorting
    switch (_sortBy) {
      case 'Price: Low to High':
        foods.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        foods.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Rating':
        foods.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Calories: Low to High':
        foods.sort((a, b) => a.calories.compareTo(b.calories));
        break;
      case 'Calories: High to Low':
        foods.sort((a, b) => b.calories.compareTo(a.calories));
        break;
      case 'Prep Time':
        foods.sort((a, b) {
          final aTime = int.parse(a.prepTime.split('-').first);
          final bTime = int.parse(b.prepTime.split('-').first);
          return aTime.compareTo(bTime);
        });
        break;
      default: // Popular (default)
        foods.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return foods;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            // Main App Bar
            SliverAppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              pinned: true,
              expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange.shade100, Colors.orange.shade50],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 70),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore All Foods',
                          style: GoogleFonts.lilitaOne(
                            fontSize: 32,
                            color: Colors.orange[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Discover delicious foods from top restaurants',
                          style: GoogleFonts.poppins(
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.orange),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: 'Search foods, restaurants, or cuisines...',
                            hintStyle: GoogleFonts.poppins(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        ),
                      IconButton(
                        icon: const Icon(Icons.filter_list, color: Colors.orange),
                        onPressed: _showFilterDialog,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Category Scroll
            SliverToBoxAdapter(
              child: SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    // "All" category
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = 'All';
                        });
                      },
                      child: Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _selectedCategory == 'All' ? Colors.orange : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '🍽️',
                              style: const TextStyle(fontSize: 28),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'All',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                color: _selectedCategory == 'All' ? Colors.white : Colors.grey[800],
                              ),
                            ),
                            Text(
                              '${_allFoods.length} items',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: _selectedCategory == 'All' ? Colors.white70 : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Other categories
                    ..._categories.map((category) => GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = category.name;
                        });
                      },
                      child: Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _selectedCategory == category.name ? category.color : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FaIcon(
                              category.icon,
                              size: 24,
                              color: _selectedCategory == category.name ? Colors.white : category.color,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              category.name.split(' ')[1],
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: _selectedCategory == category.name ? Colors.white : Colors.grey[800],
                              ),
                            ),
                            Text(
                              '${category.count} items',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: _selectedCategory == category.name ? Colors.white70 : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )).toList(),
                  ],
                ),
              ),
            ),

            // Filter Tags
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    // Active filters count
                    if (_showVegetarianOnly || _showSpicyOnly || _selectedCategory != 'All')
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'Filters: ',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.orange,
                              ),
                            ),
                            Text(
                              _getActiveFilterCount().toString(),
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 4),
                            GestureDetector(
                              onTap: _clearAllFilters,
                              child: const Icon(Icons.close, size: 14, color: Colors.orange),
                            ),
                          ],
                        ),
                      ),
                    const Spacer(),
                    // Sort button
                    GestureDetector(
                      onTap: _showSortDialog,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.sort, size: 16, color: Colors.orange),
                            const SizedBox(width: 6),
                            Text(
                              _sortBy,
                              style: GoogleFonts.poppins(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: _filteredFoods.isEmpty
            ? _buildEmptyState()
            : ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: _filteredFoods.length,
                itemBuilder: (context, index) {
                  final food = _filteredFoods[index];
                  return _buildFoodItem(food, context);
                },
              ),
      ),

      // Floating Action Button for Filters
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showFilterDialog,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.filter_alt),
        label: Text(
          'Filter',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildFoodItem(FoodItem food, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
        children: [
          // Food Header with Image
          Stack(
            children: [
              // Food Image Placeholder
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: food.imageColor.withOpacity(0.2),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: Icon(
                    _getCategoryIcon(food.category),
                    size: 80,
                    color: food.imageColor,
                  ),
                ),
              ),
              
              // Tags
              Positioned(
                top: 12,
                left: 12,
                child: Row(
                  children: [
                    // Category tag
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        food.category,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: food.imageColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Special tags
                    ...food.tags.map((tag) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: food.imageColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        tag,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )).toList(),
                  ],
                ),
              ),

              // Favorite Button
              Positioned(
                top: 12,
                right: 12,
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
                    icon: const Icon(Icons.favorite_border, color: Colors.pink),
                    onPressed: () {},
                  ),
                ),
              ),

              // Vegetarian/Spicy Badge
              Positioned(
                bottom: 12,
                left: 12,
                child: Row(
                  children: [
                    if (food.isVegetarian)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.eco, size: 14, color: Colors.green),
                            const SizedBox(width: 4),
                            Text(
                              'Veg',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (food.isSpicy)
                      Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.local_fire_department, size: 14, color: Colors.red),
                            const SizedBox(width: 4),
                            Text(
                              'Spicy',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          // Food Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            food.name,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            food.restaurant,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.orange,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text(
                            food.rating.toString(),
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  food.description,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    // Prep Time
                    Row(
                      children: [
                        const Icon(Icons.timer, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          food.prepTime,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    // Calories
                    Row(
                      children: [
                        const Icon(Icons.local_fire_department, size: 16, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          '${food.calories} cal',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Price & Add Button
                    Text(
                      '\$${food.price.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange[800],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add, color: Colors.white),
                        onPressed: () {
                          _addToCart(food);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.restaurant_menu,
                size: 80,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'No foods found',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Try adjusting your filters or search to find what you\'re looking for',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _clearAllFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Clear All Filters',
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case '🍔 Burgers':
        return FontAwesomeIcons.burger;
      case '🍕 Pizza':
        return FontAwesomeIcons.pizzaSlice;
      case '🍣 Sushi':
        return FontAwesomeIcons.fish;
      case '🍝 Pasta':
        return FontAwesomeIcons.spaghettiMonsterFlying;
      case '🍗 Chicken':
        return FontAwesomeIcons.drumstickBite;
      case '🥗 Healthy':
        return FontAwesomeIcons.leaf;
      case '🍦 Desserts':
        return FontAwesomeIcons.iceCream;
      case '☕ Drinks':
        return FontAwesomeIcons.mugHot;
      case '🌯 Wraps':
        return FontAwesomeIcons.breadSlice;
      case '🥐 Breakfast':
        return FontAwesomeIcons.bacon;
      default:
        return FontAwesomeIcons.utensils;
    }
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Filters',
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  
                  // Dietary Preferences
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dietary Preferences',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: FilterChip(
                                label: Text('Vegetarian Only'),
                                selected: _showVegetarianOnly,
                                onSelected: (selected) {
                                  setState(() {
                                    _showVegetarianOnly = selected;
                                  });
                                },
                                backgroundColor: Colors.white,
                                selectedColor: Colors.green.withOpacity(0.2),
                                labelStyle: GoogleFonts.poppins(
                                  color: _showVegetarianOnly ? Colors.green : Colors.grey[700],
                                ),
                                checkmarkColor: Colors.green,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: FilterChip(
                                label: Text('Spicy Only'),
                                selected: _showSpicyOnly,
                                onSelected: (selected) {
                                  setState(() {
                                    _showSpicyOnly = selected;
                                  });
                                },
                                backgroundColor: Colors.white,
                                selectedColor: Colors.red.withOpacity(0.2),
                                labelStyle: GoogleFonts.poppins(
                                  color: _showSpicyOnly ? Colors.red : Colors.grey[700],
                                ),
                                checkmarkColor: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Price Range
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Price Range',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Coming Soon!',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Action Buttons
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _clearAllFilters,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              'Clear All',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              setState(() {});
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              'Apply Filters',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Sort By',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ...['Popular', 'Rating', 'Price: Low to High', 'Price: High to Low', 
                  'Calories: Low to High', 'Calories: High to Low', 'Prep Time']
                  .map((option) => ListTile(
                title: Text(
                  option,
                  style: GoogleFonts.poppins(),
                ),
                trailing: _sortBy == option
                    ? const Icon(Icons.check, color: Colors.orange)
                    : null,
                onTap: () {
                  setState(() {
                    _sortBy = option;
                  });
                  Navigator.pop(context);
                },
              )).toList(),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _clearAllFilters() {
    setState(() {
      _selectedCategory = 'All';
      _showVegetarianOnly = false;
      _showSpicyOnly = false;
      _searchController.clear();
    });
  }

  int _getActiveFilterCount() {
    int count = 0;
    if (_selectedCategory != 'All') count++;
    if (_showVegetarianOnly) count++;
    if (_showSpicyOnly) count++;
    return count;
  }

  void _addToCart(FoodItem food) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "${food.name}" to cart!'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'View Cart',
          onPressed: () {},
        ),
      ),
    );
  }
}

class FoodCategory {
  final String name;
  final IconData icon;
  final Color color;
  final int count;

  FoodCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.count,
  });
}

class FoodItem {
  final String name;
  final String description;
  final double price;
  final double rating;
  final String prepTime;
  final String restaurant;
  final bool isVegetarian;
  final bool isSpicy;
  final int calories;
  final String category;
  final List<String> tags;
  final Color imageColor;

  FoodItem({
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.prepTime,
    required this.restaurant,
    required this.isVegetarian,
    required this.isSpicy,
    required this.calories,
    required this.category,
    required this.tags,
    required this.imageColor,
  });
}