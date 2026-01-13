import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FavoritePlacesScreen extends StatefulWidget {
  const FavoritePlacesScreen({super.key});

  @override
  State<FavoritePlacesScreen> createState() => _FavoritePlacesScreenState();
}

class _FavoritePlacesScreenState extends State<FavoritePlacesScreen> {
  // Categories for favorite places
  List<String> _categories = ['All', 'Home', 'Work', 'Restaurant', 'Shopping', 'Other'];
  String _selectedCategory = 'All';
  
  // Search state
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  
  // Bottom sheet state for adding/editing
  bool _isEditing = false;
  FavoritePlace? _placeToEdit;

  // Sample favorite places data
  List<FavoritePlace> _favoritePlaces = [
    FavoritePlace(
      id: '1',
      name: 'Home',
      address: '123 Main Street, San Francisco, CA 94105',
      category: 'Home',
      icon: Icons.home,
      color: Colors.blue,
      notes: 'My apartment',
      addedDate: DateTime.now().subtract(Duration(days: 30)),
      isPrimary: true,
    ),
    FavoritePlace(
      id: '2',
      name: 'Office',
      address: '456 Market Street, San Francisco, CA 94103',
      category: 'Work',
      icon: Icons.work,
      color: Colors.green,
      notes: 'Tech Company HQ',
      addedDate: DateTime.now().subtract(Duration(days: 25)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '3',
      name: 'Golden Gate Park',
      address: 'Golden Gate Park, San Francisco, CA',
      category: 'Other',
      icon: Icons.park,
      color: Colors.green,
      notes: 'Weekend picnic spot',
      addedDate: DateTime.now().subtract(Duration(days: 20)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '4',
      name: 'Starbucks',
      address: '789 Coffee Lane, San Francisco, CA 94102',
      category: 'Restaurant',
      icon: Icons.coffee,
      color: Colors.brown,
      notes: 'Morning coffee spot',
      addedDate: DateTime.now().subtract(Duration(days: 15)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '5',
      name: 'Shopping Mall',
      address: '321 Fashion Avenue, San Francisco, CA 94104',
      category: 'Shopping',
      icon: Icons.shopping_cart,
      color: Colors.purple,
      notes: 'Weekend shopping',
      addedDate: DateTime.now().subtract(Duration(days: 10)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '6',
      name: 'Gym',
      address: '555 Fitness Road, San Francisco, CA 94107',
      category: 'Other',
      icon: Icons.fitness_center,
      color: Colors.red,
      notes: 'Morning workout',
      addedDate: DateTime.now().subtract(Duration(days: 5)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '7',
      name: 'Airport',
      address: 'San Francisco International Airport, CA',
      category: 'Other',
      icon: Icons.flight,
      color: Colors.blue,
      notes: 'Flight pickups',
      addedDate: DateTime.now().subtract(Duration(days: 3)),
      isPrimary: false,
    ),
    FavoritePlace(
      id: '8',
      name: 'Movie Theater',
      address: '888 Cinema Street, San Francisco, CA 94109',
      category: 'Other',
      icon: Icons.movie,
      color: Colors.orange,
      notes: 'Friday night movies',
      addedDate: DateTime.now().subtract(Duration(days: 2)),
      isPrimary: false,
    ),
  ];

  // Get filtered places based on category
  List<FavoritePlace> get _filteredPlaces {
    if (_selectedCategory == 'All') return _favoritePlaces;
    return _favoritePlaces.where((place) => place.category == _selectedCategory).toList();
  }

  // Get places matching search query
  List<FavoritePlace> get _searchedPlaces {
    if (_searchController.text.isEmpty) return _filteredPlaces;
    
    final query = _searchController.text.toLowerCase();
    return _filteredPlaces.where((place) {
      return place.name.toLowerCase().contains(query) ||
             place.address.toLowerCase().contains(query) ||
             place.notes.toLowerCase().contains(query) ||
             place.category.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddPlaceBottomSheet({FavoritePlace? place}) {
    _isEditing = place != null;
    _placeToEdit = place;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _buildAddEditPlaceBottomSheet(place);
      },
    );
  }

  void _deletePlace(FavoritePlace place) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Place'),
          content: Text('Are you sure you want to delete "${place.name}" from your favorites?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _favoritePlaces.removeWhere((p) => p.id == place.id);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('"${place.name}" removed from favorites'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _setAsPrimary(FavoritePlace place) {
    setState(() {
      // Remove primary status from all places
      for (var p in _favoritePlaces) {
        p.isPrimary = false;
      }
      // Set the selected place as primary
      final index = _favoritePlaces.indexWhere((p) => p.id == place.id);
      if (index != -1) {
        _favoritePlaces[index] = place.copyWith(isPrimary: true);
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${place.name}" set as primary location'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _copyAddress(FavoritePlace place) {
    Clipboard.setData(ClipboardData(text: place.address));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Address copied to clipboard'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _quickBookRide(FavoritePlace place) {
    // In a real app, this would navigate to booking screen with pre-filled destination
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Quick Ride Booking'),
          content: Text('Book a ride to "${place.name}"?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigate to booking screen with this destination
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Booking ride to ${place.name}'),
                    backgroundColor: Colors.black,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
              ),
              child: const Text('Book Ride'),
            ),
          ],
        );
      },
    );
  }

  void _showPlaceDetails(FavoritePlace place) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _buildPlaceDetailsBottomSheet(place);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPlaceBottomSheet(),
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button and title
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[100],
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Favorite Places',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    // Search icon
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isSearching = !_isSearching;
                          if (!_isSearching) {
                            _searchController.clear();
                          }
                        });
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[100],
                        ),
                        child: Icon(
                          _isSearching ? Icons.close : Icons.search,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Search bar (visible when searching)
                if (_isSearching)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search favorite places...',
                        border: InputBorder.none,
                        icon: Icon(Icons.search, color: Colors.grey),
                      ),
                      autofocus: true,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                
                if (!_isSearching) const SizedBox(height: 8),
                
                // Category filter chips
                if (!_isSearching)
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _categories.map((category) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(category),
                            selected: _selectedCategory == category,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = category;
                              });
                            },
                            backgroundColor: Colors.grey[100],
                            selectedColor: Colors.black,
                            labelStyle: TextStyle(
                              color: _selectedCategory == category ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
          
          // Stats bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  count: _favoritePlaces.length.toString(),
                  label: 'Total Places',
                  icon: Icons.location_on,
                  color: Colors.blue,
                ),
                _buildStatItem(
                  count: _favoritePlaces.where((p) => p.category == 'Home').length.toString(),
                  label: 'Home',
                  icon: Icons.home,
                  color: Colors.green,
                ),
                _buildStatItem(
                  count: _favoritePlaces.where((p) => p.category == 'Work').length.toString(),
                  label: 'Work',
                  icon: Icons.work,
                  color: Colors.purple,
                ),
              ],
            ),
          ),
          
          // Places list
          Expanded(
            child: _searchedPlaces.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _searchedPlaces.length,
                    itemBuilder: (context, index) {
                      final place = _searchedPlaces[index];
                      return _buildPlaceCard(place);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String count,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.1),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 4),
                Text(
                  count,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceCard(FavoritePlace place) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showPlaceDetails(place),
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Icon with category badge
                Stack(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: place.color.withOpacity(0.2),
                      ),
                      child: Icon(
                        place.icon,
                        color: place.color,
                        size: 28,
                      ),
                    ),
                    if (place.isPrimary)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.amber,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.star,
                            size: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                
                const SizedBox(width: 16),
                
                // Place details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            place.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              place.category,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          if (place.isPrimary)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Primary',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.amber[800],
                                ),
                              ),
                            ),
                        ],
                      ),
                      
                      const SizedBox(height: 4),
                      
                      Text(
                        place.address,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      if (place.notes.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            place.notes,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                              fontStyle: FontStyle.italic,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
                
                const SizedBox(width: 12),
                
                // Quick action button
                IconButton(
                  onPressed: () => _quickBookRide(place),
                  icon: const Icon(
                    Icons.directions_car,
                    color: Colors.black,
                  ),
                  tooltip: 'Book ride to this location',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),
          Text(
            'No favorite places',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedCategory == 'All'
                ? 'Add your frequently visited places'
                : 'No places in $_selectedCategory category',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => _showAddPlaceBottomSheet(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text(
              'Add First Place',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceDetailsBottomSheet(FavoritePlace place) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Drag indicator
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: place.color.withOpacity(0.2),
                  ),
                  child: Icon(
                    place.icon,
                    color: place.color,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              place.category,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          if (place.isPrimary)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Primary',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.amber[800],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Details sections
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Address section
                  _buildDetailSection(
                    title: 'Address',
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 24,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                place.address,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Additional info
                  _buildDetailSection(
                    title: 'Additional Information',
                    children: [
                      _buildDetailRow(
                        label: 'Notes',
                        value: place.notes.isNotEmpty ? place.notes : 'No notes added',
                        icon: Icons.note,
                      ),
                      _buildDetailRow(
                        label: 'Added Date',
                        value: _formatDate(place.addedDate),
                        icon: Icons.calendar_today,
                      ),
                      _buildDetailRow(
                        label: 'Category',
                        value: place.category,
                        icon: place.icon,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Quick actions
                  const Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildQuickActionButton(
                        icon: Icons.directions_car,
                        label: 'Book Ride',
                        color: Colors.black,
                        onPressed: () {
                          Navigator.pop(context);
                          _quickBookRide(place);
                        },
                      ),
                      _buildQuickActionButton(
                        icon: Icons.copy,
                        label: 'Copy Address',
                        color: Colors.blue,
                        onPressed: () {
                          Navigator.pop(context);
                          _copyAddress(place);
                        },
                      ),
                      if (!place.isPrimary)
                        _buildQuickActionButton(
                          icon: Icons.star,
                          label: 'Set as Primary',
                          color: Colors.amber,
                          onPressed: () {
                            Navigator.pop(context);
                            _setAsPrimary(place);
                          },
                        ),
                      _buildQuickActionButton(
                        icon: Icons.edit,
                        label: 'Edit',
                        color: Colors.green,
                        onPressed: () {
                          Navigator.pop(context);
                          _showAddPlaceBottomSheet(place: place);
                        },
                      ),
                      _buildQuickActionButton(
                        icon: Icons.delete,
                        label: 'Delete',
                        color: Colors.red,
                        onPressed: () {
                          Navigator.pop(context);
                          _deletePlace(place);
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddEditPlaceBottomSheet(FavoritePlace? place) {
    final formKey = GlobalKey<FormState>();
    String name = place?.name ?? '';
    String address = place?.address ?? '';
    String category = place?.category ?? 'Home';
    String notes = place?.notes ?? '';
    IconData icon = place?.icon ?? Icons.location_on;
    Color color = place?.color ?? Colors.blue;
    bool isPrimary = place?.isPrimary ?? false;
    
    final List<Map<String, dynamic>> iconOptions = [
      {'icon': Icons.home, 'label': 'Home', 'color': Colors.blue},
      {'icon': Icons.work, 'label': 'Work', 'color': Colors.green},
      {'icon': Icons.restaurant, 'label': 'Restaurant', 'color': Colors.red},
      {'icon': Icons.coffee, 'label': 'Coffee', 'color': Colors.brown},
      {'icon': Icons.shopping_cart, 'label': 'Shopping', 'color': Colors.purple},
      {'icon': Icons.movie, 'label': 'Entertainment', 'color': Colors.orange},
      {'icon': Icons.fitness_center, 'label': 'Gym', 'color': Colors.red},
      {'icon': Icons.local_hospital, 'label': 'Hospital', 'color': Colors.pink},
      {'icon': Icons.school, 'label': 'School', 'color': Colors.blue},
      {'icon': Icons.flight, 'label': 'Airport', 'color': Colors.blue},
      {'icon': Icons.park, 'label': 'Park', 'color': Colors.green},
      {'icon': Icons.local_gas_station, 'label': 'Gas Station', 'color': Colors.orange},
    ];

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                // Drag indicator
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[100],
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _isEditing ? 'Edit Place' : 'Add New Place',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      if (_isEditing)
                        IconButton(
                          onPressed: () => _deletePlace(place!),
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Form content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon selection
                        const Text(
                          'Select Icon',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        
                        SizedBox(
                          height: 100,
                          child: GridView.builder(
                            scrollDirection: Axis.horizontal,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              childAspectRatio: 1,
                            ),
                            itemCount: iconOptions.length,
                            itemBuilder: (context, index) {
                              final option = iconOptions[index];
                              final isSelected = icon == option['icon'];
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    icon = option['icon'] as IconData;
                                    color = option['color'] as Color;
                                    category = option['label'] as String;
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected ? color.withOpacity(0.2) : Colors.grey[100],
                                    border: Border.all(
                                      color: isSelected ? color : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      option['icon'] as IconData,
                                      color: isSelected ? color : Colors.grey[600],
                                      size: 24,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Name field
                        TextFormField(
                          initialValue: name,
                          decoration: InputDecoration(
                            labelText: 'Place Name',
                            prefixIcon: const Icon(Icons.edit),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a name for this place';
                            }
                            return null;
                          },
                          onChanged: (value) => name = value,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Address field
                        TextFormField(
                          initialValue: address,
                          decoration: InputDecoration(
                            labelText: 'Address',
                            prefixIcon: const Icon(Icons.location_on),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter the address';
                            }
                            return null;
                          },
                          onChanged: (value) => address = value,
                          maxLines: 2,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Category dropdown
                        DropdownButtonFormField<String>(
                          value: category,
                          decoration: InputDecoration(
                            labelText: 'Category',
                            prefixIcon: const Icon(Icons.category),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          items: _categories
                              .where((cat) => cat != 'All')
                              .map((category) {
                            return DropdownMenuItem<String>(
                              value: category,
                              child: Text(category),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              category = value!;
                              // Update icon based on category
                              final option = iconOptions.firstWhere(
                                (opt) => opt['label'] == value,
                                orElse: () => iconOptions[0],
                              );
                              icon = option['icon'] as IconData;
                              color = option['color'] as Color;
                            });
                          },
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Notes field
                        TextFormField(
                          initialValue: notes,
                          decoration: InputDecoration(
                            labelText: 'Notes (Optional)',
                            prefixIcon: const Icon(Icons.note),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          onChanged: (value) => notes = value,
                          maxLines: 3,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Set as primary checkbox
                        if (!_isEditing || !isPrimary)
                          Row(
                            children: [
                              Checkbox(
                                value: isPrimary,
                                onChanged: (value) {
                                  setState(() {
                                    isPrimary = value ?? false;
                                  });
                                },
                              ),
                              const SizedBox(width: 8),
                              const Text('Set as primary location'),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.info,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        
                        const SizedBox(height: 32),
                        
                        // Save button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                if (isPrimary) {
                                  // Remove primary status from all places
                                  for (var p in _favoritePlaces) {
                                    p.isPrimary = false;
                                  }
                                }
                                
                                if (_isEditing) {
                                  // Update existing place
                                  final index = _favoritePlaces
                                      .indexWhere((p) => p.id == place!.id);
                                  if (index != -1) {
                                    _favoritePlaces[index] = FavoritePlace(
                                      id: place!.id,
                                      name: name,
                                      address: address,
                                      category: category,
                                      icon: icon,
                                      color: color,
                                      notes: notes,
                                      addedDate: place.addedDate,
                                      isPrimary: isPrimary,
                                    );
                                  }
                                } else {
                                  // Add new place
                                  final newPlace = FavoritePlace(
                                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                                    name: name,
                                    address: address,
                                    category: category,
                                    icon: icon,
                                    color: color,
                                    notes: notes,
                                    addedDate: DateTime.now(),
                                    isPrimary: isPrimary,
                                  );
                                  _favoritePlaces.insert(0, newPlace);
                                }
                                
                                Navigator.pop(context);
                                setState(() {});
                                
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      _isEditing
                                          ? 'Place updated successfully'
                                          : 'Place added to favorites',
                                    ),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              _isEditing ? 'Update Place' : 'Add to Favorites',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Colors.grey[600],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// Favorite Place Data Model
class FavoritePlace {
  final String id;
  final String name;
  final String address;
  final String category;
  final IconData icon;
  final Color color;
  final String notes;
  final DateTime addedDate;
  bool isPrimary;

  FavoritePlace({
    required this.id,
    required this.name,
    required this.address,
    required this.category,
    required this.icon,
    required this.color,
    required this.notes,
    required this.addedDate,
    this.isPrimary = false,
  });

  FavoritePlace copyWith({
    String? id,
    String? name,
    String? address,
    String? category,
    IconData? icon,
    Color? color,
    String? notes,
    DateTime? addedDate,
    bool? isPrimary,
  }) {
    return FavoritePlace(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      addedDate: addedDate ?? this.addedDate,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }
}