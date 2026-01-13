import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RideHistoryScreen extends StatefulWidget {
  const RideHistoryScreen({super.key});

  @override
  State<RideHistoryScreen> createState() => _RideHistoryScreenState();
}

class _RideHistoryScreenState extends State<RideHistoryScreen> {
  // Filter state
  String _selectedFilter = 'All'; // All, Completed, Cancelled, Upcoming
  List<String> _filters = ['All', 'Completed', 'Cancelled', 'Upcoming'];
  
  // Search state
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  // Sample ride history data
  final List<RideHistory> _rides = [
    RideHistory(
      id: 'RIDE001',
      date: DateTime.now().subtract(Duration(hours: 2)),
      pickup: '123 Main Street, San Francisco',
      destination: '456 Market Street, San Francisco',
      driverName: 'John Smith',
      driverRating: 4.8,
      carModel: 'Toyota Camry',
      licensePlate: 'ABC123',
      fare: 25.50,
      status: RideStatus.completed,
      paymentMethod: 'Visa ****1234',
      distance: '5.2 km',
      duration: '15 min',
    ),
    RideHistory(
      id: 'RIDE002',
      date: DateTime.now().subtract(Duration(days: 1)),
      pickup: '789 Oak Avenue, San Francisco',
      destination: '321 Pine Street, San Francisco',
      driverName: 'Sarah Johnson',
      driverRating: 4.9,
      carModel: 'Honda Accord',
      licensePlate: 'XYZ789',
      fare: 18.75,
      status: RideStatus.completed,
      paymentMethod: 'PayPal',
      distance: '3.8 km',
      duration: '12 min',
    ),
    RideHistory(
      id: 'RIDE003',
      date: DateTime.now().subtract(Duration(days: 2)),
      pickup: '555 California Street',
      destination: '888 Union Square',
      driverName: 'Mike Brown',
      driverRating: 4.5,
      carModel: 'Tesla Model 3',
      licensePlate: 'TES123',
      fare: 32.00,
      status: RideStatus.cancelled,
      paymentMethod: 'Mastercard ****5678',
      distance: '7.1 km',
      duration: '20 min',
      cancellationReason: 'Driver cancelled',
    ),
    RideHistory(
      id: 'RIDE004',
      date: DateTime.now().subtract(Duration(days: 3)),
      pickup: '999 Mission Street',
      destination: '444 Castro District',
      driverName: 'Lisa Wang',
      driverRating: 4.7,
      carModel: 'Toyota Prius',
      licensePlate: 'PRI456',
      fare: 22.30,
      status: RideStatus.completed,
      paymentMethod: 'Apple Pay',
      distance: '6.3 km',
      duration: '18 min',
    ),
    RideHistory(
      id: 'RIDE005',
      date: DateTime.now().add(Duration(hours: 3)),
      pickup: '111 Lombard Street',
      destination: '222 Fisherman\'s Wharf',
      driverName: 'Robert Garcia',
      driverRating: 4.6,
      carModel: 'Hyundai Sonata',
      licensePlate: 'HYU789',
      fare: 19.50,
      status: RideStatus.upcoming,
      paymentMethod: 'Visa ****9876',
      distance: '4.5 km',
      duration: '14 min',
    ),
    RideHistory(
      id: 'RIDE006',
      date: DateTime.now().subtract(Duration(days: 4)),
      pickup: '333 Haight Street',
      destination: '666 Golden Gate Park',
      driverName: 'David Lee',
      driverRating: 4.9,
      carModel: 'BMW 3 Series',
      licensePlate: 'BMW333',
      fare: 28.75,
      status: RideStatus.completed,
      paymentMethod: 'Google Pay',
      distance: '8.2 km',
      duration: '22 min',
    ),
    RideHistory(
      id: 'RIDE007',
      date: DateTime.now().subtract(Duration(days: 5)),
      pickup: '777 Sutter Street',
      destination: '888 Chinatown',
      driverName: 'Maria Rodriguez',
      driverRating: 4.4,
      carModel: 'Ford Fusion',
      licensePlate: 'FOR777',
      fare: 21.00,
      status: RideStatus.cancelled,
      paymentMethod: 'Cash',
      distance: '5.7 km',
      duration: '16 min',
      cancellationReason: 'Passenger cancelled',
    ),
  ];

  // Get filtered rides based on selected filter
  List<RideHistory> get _filteredRides {
    if (_selectedFilter == 'All') return _rides;
    if (_selectedFilter == 'Completed') {
      return _rides.where((ride) => ride.status == RideStatus.completed).toList();
    }
    if (_selectedFilter == 'Cancelled') {
      return _rides.where((ride) => ride.status == RideStatus.cancelled).toList();
    }
    if (_selectedFilter == 'Upcoming') {
      return _rides.where((ride) => ride.status == RideStatus.upcoming).toList();
    }
    return _rides;
  }

  // Get rides matching search query
  List<RideHistory> get _searchedRides {
    if (_searchController.text.isEmpty) return _filteredRides;
    
    final query = _searchController.text.toLowerCase();
    return _filteredRides.where((ride) {
      return ride.pickup.toLowerCase().contains(query) ||
             ride.destination.toLowerCase().contains(query) ||
             ride.driverName.toLowerCase().contains(query) ||
             ride.carModel.toLowerCase().contains(query) ||
             ride.id.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showRideDetails(RideHistory ride) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _buildRideDetailsBottomSheet(ride);
      },
    );
  }

  void _showReceipt(RideHistory ride) {
    showDialog(
      context: context,
      builder: (context) {
        return _buildReceiptDialog(ride);
      },
    );
  }

  void _cancelUpcomingRide(RideHistory ride) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Cancel Ride'),
          content: const Text('Are you sure you want to cancel this upcoming ride? A cancellation fee may apply.'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'No',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // In real app, you would call API to cancel ride
                setState(() {
                  // Update ride status to cancelled
                  final index = _rides.indexWhere((r) => r.id == ride.id);
                  if (index != -1) {
                    _rides[index] = ride.copyWith(
                      status: RideStatus.cancelled,
                      cancellationReason: 'Passenger cancelled',
                    );
                  }
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Ride cancelled successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Yes, Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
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
                      'Ride History',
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
                        hintText: 'Search by location, driver, or ride ID...',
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
                
                // Filter chips
                if (!_isSearching)
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: _filters.map((filter) {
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
                            backgroundColor: Colors.grey[100],
                            selectedColor: Colors.black,
                            labelStyle: TextStyle(
                              color: _selectedFilter == filter ? Colors.white : Colors.black,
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
                  count: _rides.where((r) => r.status == RideStatus.completed).length.toString(),
                  label: 'Completed',
                  color: Colors.green,
                ),
                _buildStatItem(
                  count: _rides.where((r) => r.status == RideStatus.upcoming).length.toString(),
                  label: 'Upcoming',
                  color: Colors.blue,
                ),
                _buildStatItem(
                  count: _rides.where((r) => r.status == RideStatus.cancelled).length.toString(),
                  label: 'Cancelled',
                  color: Colors.orange,
                ),
              ],
            ),
          ),
          
          // Rides list
          Expanded(
            child: _searchedRides.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _searchedRides.length,
                    itemBuilder: (context, index) {
                      final ride = _searchedRides[index];
                      return _buildRideCard(ride);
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
            child: Text(
              count,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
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

  Widget _buildRideCard(RideHistory ride) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
          onTap: () => _showRideDetails(ride),
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with status and date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStatusColor(ride.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _getStatusText(ride.status),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(ride.status),
                        ),
                      ),
                    ),
                    Text(
                      DateFormat('MMM dd, yyyy').format(ride.date),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Ride ID and fare
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ride #${ride.id}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '\$${ride.fare.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Locations
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Location indicators
                    Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green,
                          ),
                        ),
                        Container(
                          width: 2,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(width: 12),
                    
                    // Location texts
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'From',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            ride.pickup,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          Text(
                            'To',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            ride.destination,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Driver info and action buttons
                Row(
                  children: [
                    // Driver info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Driver',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[500],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.person,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                ride.driverName,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Colors.amber,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    ride.driverRating.toString(),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    // Action buttons
                    if (ride.status == RideStatus.completed)
                      ElevatedButton(
                        onPressed: () => _showReceipt(ride),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text(
                          'Receipt',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    
                    if (ride.status == RideStatus.upcoming)
                      ElevatedButton(
                        onPressed: () => _cancelUpcomingRide(ride),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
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
            Icons.history,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),
          Text(
            'No rides found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter == 'All' 
                ? 'You haven\'t taken any rides yet'
                : 'No $_selectedFilter.toLowerCase() rides',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Go back to home to book a ride
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text(
              'Book Your First Ride',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRideDetailsBottomSheet(RideHistory ride) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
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
                const Text(
                  'Ride Details',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Ride status banner
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _getStatusColor(ride.status).withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Icon(
                  _getStatusIcon(ride.status),
                  color: _getStatusColor(ride.status),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getStatusText(ride.status),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _getStatusColor(ride.status),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getStatusDescription(ride.status, ride.date),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                if (ride.status == RideStatus.cancelled && ride.cancellationReason != null)
                  Text(
                    ride.cancellationReason!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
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
                  // Ride ID and Date
                  _buildDetailSection(
                    title: 'Ride Information',
                    children: [
                      _buildDetailRow(
                        label: 'Ride ID',
                        value: ride.id,
                        icon: Icons.confirmation_number,
                      ),
                      _buildDetailRow(
                        label: 'Date & Time',
                        value: DateFormat('MMM dd, yyyy • hh:mm a').format(ride.date),
                        icon: Icons.calendar_today,
                      ),
                      _buildDetailRow(
                        label: 'Distance',
                        value: ride.distance,
                        icon: Icons.directions,
                      ),
                      _buildDetailRow(
                        label: 'Duration',
                        value: ride.duration,
                        icon: Icons.timer,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Locations
                  _buildDetailSection(
                    title: 'Locations',
                    children: [
                      _buildLocationRow(
                        label: 'Pickup',
                        address: ride.pickup,
                        icon: Icons.location_on,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 16),
                      _buildLocationRow(
                        label: 'Destination',
                        address: ride.destination,
                        icon: Icons.location_on,
                        color: Colors.red,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Driver Information
                  _buildDetailSection(
                    title: 'Driver Information',
                    children: [
                      _buildDriverInfoRow(
                        driverName: ride.driverName,
                        rating: ride.driverRating,
                        carModel: ride.carModel,
                        licensePlate: ride.licensePlate,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Payment Details
                  _buildDetailSection(
                    title: 'Payment Details',
                    children: [
                      _buildDetailRow(
                        label: 'Fare',
                        value: '\$${ride.fare.toStringAsFixed(2)}',
                        icon: Icons.attach_money,
                      ),
                      if (ride.status == RideStatus.completed)
                        _buildDetailRow(
                          label: 'Payment Method',
                          value: ride.paymentMethod,
                          icon: Icons.payment,
                        ),
                      _buildDetailRow(
                        label: 'Payment Status',
                        value: ride.status == RideStatus.completed ? 'Paid' : 'Pending',
                        icon: Icons.check_circle,
                        valueColor: ride.status == RideStatus.completed ? Colors.green : Colors.orange,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Action buttons
                  if (ride.status == RideStatus.completed)
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              _showReceipt(ride);
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              side: BorderSide(color: Colors.grey[300]!),
                            ),
                            child: const Text(
                              'View Receipt',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Rate this ride
                              Navigator.pop(context);
                              _showRatingDialog(ride);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              'Rate Ride',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  
                  if (ride.status == RideStatus.upcoming)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _cancelUpcomingRide(ride);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          'Cancel Ride',
                          style: TextStyle(color: Colors.white),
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
    Color? valueColor,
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
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: valueColor ?? Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow({
    required String label,
    required String address,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.2),
          ),
          child: Icon(
            icon,
            size: 16,
            color: color,
          ),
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
              const SizedBox(height: 4),
              Text(
                address,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDriverInfoRow({
    required String driverName,
    required double rating,
    required String carModel,
    required String licensePlate,
  }) {
    return Row(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.blue[100],
          ),
          child: const Icon(
            Icons.person,
            size: 30,
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                driverName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Colors.amber,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    rating.toString(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '$carModel • $licensePlate',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
          ElevatedButton(
            onPressed: () {
              // Contact driver
              Navigator.pop(context);
              _contactDriver(driverName);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text(
              'Contact',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildReceiptDialog(RideHistory ride) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Receipt header
            const Text(
              'RIDE RECEIPT',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ride #${ride.id}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            
            // Company logo/info
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(color: Colors.grey[300]!),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_car,
                    color: Colors.black,
                    size: 30,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Ehailing',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Receipt details
            Column(
              children: [
                _buildReceiptRow(
                  label: 'Date',
                  value: DateFormat('MMM dd, yyyy').format(ride.date),
                ),
                _buildReceiptRow(
                  label: 'Time',
                  value: DateFormat('hh:mm a').format(ride.date),
                ),
                _buildReceiptRow(
                  label: 'Pickup',
                  value: ride.pickup,
                ),
                _buildReceiptRow(
                  label: 'Destination',
                  value: ride.destination,
                ),
                _buildReceiptRow(
                  label: 'Distance',
                  value: ride.distance,
                ),
                _buildReceiptRow(
                  label: 'Duration',
                  value: ride.duration,
                ),
                _buildReceiptRow(
                  label: 'Driver',
                  value: ride.driverName,
                ),
                _buildReceiptRow(
                  label: 'Vehicle',
                  value: '${ride.carModel} (${ride.licensePlate})',
                ),
                const SizedBox(height: 16),
                _buildReceiptRow(
                  label: 'Base Fare',
                  value: '\$${(ride.fare * 0.6).toStringAsFixed(2)}',
                ),
                _buildReceiptRow(
                  label: 'Distance Charge',
                  value: '\$${(ride.fare * 0.3).toStringAsFixed(2)}',
                ),
                _buildReceiptRow(
                  label: 'Service Fee',
                  value: '\$${(ride.fare * 0.1).toStringAsFixed(2)}',
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.symmetric(
                      horizontal: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  child: _buildReceiptRow(
                    label: 'Total Amount',
                    value: '\$${ride.fare.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                ),
                const SizedBox(height: 8),
                _buildReceiptRow(
                  label: 'Payment Method',
                  value: ride.paymentMethod,
                ),
                _buildReceiptRow(
                  label: 'Payment Status',
                  value: 'Paid',
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Share receipt
                      Navigator.pop(context);
                      _shareReceipt(ride);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      side: BorderSide(color: Colors.grey[300]!),
                    ),
                    child: const Text(
                      'Share',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Download receipt
                      Navigator.pop(context);
                      _downloadReceipt(ride);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Download',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiptRow({
    required String label,
    required String value,
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? Colors.black : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog(RideHistory ride) {
    double rating = ride.driverRating;
    String review = '';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Rate Your Ride'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'How was your ride experience?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Star rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return IconButton(
                          onPressed: () {
                            setState(() {
                              rating = (index + 1).toDouble();
                            });
                          },
                          icon: Icon(
                            index < rating.floor() ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                            size: 40,
                          ),
                        );
                      }),
                    ),
                    
                    const SizedBox(height: 8),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Review text
                    TextField(
                      onChanged: (value) {
                        review = value;
                      },
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Add a review (optional)...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Additional feedback
                    const Text(
                      'Rate additional aspects:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    _buildRatingAspect(
                      label: 'Driver',
                      initialRating: rating,
                      onChanged: (value) {},
                    ),
                    _buildRatingAspect(
                      label: 'Cleanliness',
                      initialRating: rating,
                      onChanged: (value) {},
                    ),
                    _buildRatingAspect(
                      label: 'Safety',
                      initialRating: rating,
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Thank you for your rating!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: const Text('Submit Rating'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildRatingAspect({
    required String label,
    required double initialRating,
    required Function(double) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < initialRating.floor() ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 20,
              );
            }),
          ),
        ],
      ),
    );
  }

  void _contactDriver(String driverName) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Contact $driverName'),
          content: const Text('Choose how you would like to contact the driver:'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Call driver
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Calling driver...'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Call'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Message driver
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opening chat...'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Message'),
            ),
          ],
        );
      },
    );
  }

  void _shareReceipt(RideHistory ride) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sharing receipt...'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _downloadReceipt(RideHistory ride) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading receipt...'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Helper methods for status
  Color _getStatusColor(RideStatus status) {
    switch (status) {
      case RideStatus.completed:
        return Colors.green;
      case RideStatus.upcoming:
        return Colors.blue;
      case RideStatus.cancelled:
        return Colors.orange;
    }
  }

  String _getStatusText(RideStatus status) {
    switch (status) {
      case RideStatus.completed:
        return 'Completed';
      case RideStatus.upcoming:
        return 'Upcoming';
      case RideStatus.cancelled:
        return 'Cancelled';
    }
  }

  IconData _getStatusIcon(RideStatus status) {
    switch (status) {
      case RideStatus.completed:
        return Icons.check_circle;
      case RideStatus.upcoming:
        return Icons.schedule;
      case RideStatus.cancelled:
        return Icons.cancel;
    }
  }

  String _getStatusDescription(RideStatus status, DateTime date) {
    switch (status) {
      case RideStatus.completed:
        return 'Completed on ${DateFormat('MMM dd').format(date)}';
      case RideStatus.upcoming:
        return 'Scheduled for ${DateFormat('MMM dd, hh:mm a').format(date)}';
      case RideStatus.cancelled:
        return 'Cancelled on ${DateFormat('MMM dd').format(date)}';
    }
  }
}

// Ride History Data Model
class RideHistory {
  final String id;
  final DateTime date;
  final String pickup;
  final String destination;
  final String driverName;
  final double driverRating;
  final String carModel;
  final String licensePlate;
  final double fare;
  final RideStatus status;
  final String paymentMethod;
  final String distance;
  final String duration;
  final String? cancellationReason;

  RideHistory({
    required this.id,
    required this.date,
    required this.pickup,
    required this.destination,
    required this.driverName,
    required this.driverRating,
    required this.carModel,
    required this.licensePlate,
    required this.fare,
    required this.status,
    required this.paymentMethod,
    required this.distance,
    required this.duration,
    this.cancellationReason,
  });

  RideHistory copyWith({
    String? id,
    DateTime? date,
    String? pickup,
    String? destination,
    String? driverName,
    double? driverRating,
    String? carModel,
    String? licensePlate,
    double? fare,
    RideStatus? status,
    String? paymentMethod,
    String? distance,
    String? duration,
    String? cancellationReason,
  }) {
    return RideHistory(
      id: id ?? this.id,
      date: date ?? this.date,
      pickup: pickup ?? this.pickup,
      destination: destination ?? this.destination,
      driverName: driverName ?? this.driverName,
      driverRating: driverRating ?? this.driverRating,
      carModel: carModel ?? this.carModel,
      licensePlate: licensePlate ?? this.licensePlate,
      fare: fare ?? this.fare,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
      cancellationReason: cancellationReason ?? this.cancellationReason,
    );
  }
}

enum RideStatus {
  completed,
  upcoming,
  cancelled,
}