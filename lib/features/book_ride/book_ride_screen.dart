import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BookRideScreen extends StatefulWidget {
  final String destinationAddress;
  final LatLng destinationLatLng;
  final String currentAddress;

  const BookRideScreen({
    super.key,
    required this.destinationAddress,
    required this.destinationLatLng,
    required this.currentAddress,
  });

  @override
  State<BookRideScreen> createState() => _BookRideScreenState();
}

class _BookRideScreenState extends State<BookRideScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  
  LatLng? _currentLocation;
  Set<Marker> _markers = {};
  bool _isLoading = true;
  
  // Hardcoded values for demo
  double _totalDistance = 25.0; // km (Harare to Chitungwiza approx distance)
  double _estimatedPrice = 18.50;
  int _estimatedTime = 35; // minutes
  
  // Driver details
  List<Driver> _nearbyDrivers = [];
  
  // Selected ride type
  RideType _selectedRideType = RideType.standard;
  
  // Hardcoded current location (Harare city center)
  static const LatLng _hardcodedCurrentLocation = LatLng(-17.824858, 31.053028);
  
  // Hardcoded destination (Chitungwiza city center)
  static const LatLng _hardcodedDestination = LatLng(-18.0122, 31.0756);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeMap();
    });
  }

  Future<void> _initializeMap() async {
    try {
      // Use hardcoded current location
      setState(() {
        _currentLocation = _hardcodedCurrentLocation;
        
        // Add markers
        _addMarkers();
        
        // Add nearby drivers
        _addNearbyDrivers();
        
        _isLoading = false;
      });

      // Animate camera to show both locations
      if (_mapController.isCompleted) {
        final GoogleMapController controller = await _mapController.future;
        final bounds = LatLngBounds(
          southwest: LatLng(
            _currentLocation!.latitude < widget.destinationLatLng.latitude 
                ? _currentLocation!.latitude 
                : widget.destinationLatLng.latitude,
            _currentLocation!.longitude < widget.destinationLatLng.longitude 
                ? _currentLocation!.longitude 
                : widget.destinationLatLng.longitude,
          ),
          northeast: LatLng(
            _currentLocation!.latitude > widget.destinationLatLng.latitude 
                ? _currentLocation!.latitude 
                : widget.destinationLatLng.latitude,
            _currentLocation!.longitude > widget.destinationLatLng.longitude 
                ? _currentLocation!.longitude 
                : widget.destinationLatLng.longitude,
          ),
        );
        
        controller.animateCamera(
          CameraUpdate.newLatLngBounds(bounds, 100),
        );
      }
      
    } catch (e) {
      print("Error initializing map: $e");
      setState(() {
        _currentLocation = _hardcodedCurrentLocation;
        _addMarkers();
        _addNearbyDrivers();
        _isLoading = false;
      });
    }
  }

  void _addMarkers() {
    if (_currentLocation == null) return;
    
    // Clear existing markers
    _markers.clear();
    
    // Add current location marker (Blue)
    _markers.add(
      Marker(
        markerId: const MarkerId('current_location'),
        position: _currentLocation!,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: const InfoWindow(title: 'Your Location'),
        zIndex: 2,
      ),
    );
    
    // Add destination marker (Red)
    _markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: widget.destinationLatLng,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(title: widget.destinationAddress),
        zIndex: 2,
      ),
    );
  }

  void _addNearbyDrivers() {
    if (_currentLocation == null) return;
    
    // Generate 3 random drivers around current location
    _nearbyDrivers.clear();
    
    // Predefined driver positions around Harare
    List<LatLng> driverPositions = [
      LatLng(-17.8200, 31.0480), // North-East of current location
      LatLng(-17.8280, 31.0500), // South-East
      LatLng(-17.8250, 31.0580), // East
    ];
    
    for (int i = 0; i < 3; i++) {
      LatLng driverLocation = driverPositions[i];
      
      Driver driver = Driver(
        id: 'driver_$i',
        name: 'Driver ${i + 1}',
        location: driverLocation,
        rating: 4.5 + (RandomHelper.nextDouble() * 0.5), // 4.5 to 5.0
        carModel: i == 0 ? 'Toyota Camry' : i == 1 ? 'Honda Civic' : 'Hyundai Elantra',
        licensePlate: 'ABC-${123 + i}',
        eta: 3 + i, // 3, 4, 5 minutes
      );
      
      _nearbyDrivers.add(driver);
      
      // Add driver marker with car icon (Green)
      _markers.add(
        Marker(
          markerId: MarkerId(driver.id),
          position: driver.location,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          rotation: 45,
          infoWindow: InfoWindow(
            title: '${driver.name} - ${driver.carModel}',
            snippet: 'ETA: ${driver.eta} min | Rating: ${driver.rating.toStringAsFixed(1)}',
          ),
        ),
      );
    }
  }

  void _updateEstimatedPrice() {
    double baseFare = 2.5;
    double perKmRate = 0.0;
    double perMinuteRate = 0.0;
    
    switch (_selectedRideType) {
      case RideType.standard:
        perKmRate = 1.2;
        perMinuteRate = 0.3;
        break;
      case RideType.economy:
        perKmRate = 0.9;
        perMinuteRate = 0.2;
        break;
      case RideType.premium:
        perKmRate = 2.0;
        perMinuteRate = 0.5;
        break;
      case RideType.bike:
        perKmRate = 0.5;
        perMinuteRate = 0.1;
        break;
    }
    
    _estimatedPrice = baseFare + 
                     (_totalDistance * perKmRate) + 
                     (_estimatedTime * perMinuteRate);
    
    // Ensure minimum price
    if (_estimatedPrice < 3.0) _estimatedPrice = 3.0;
    
    setState(() {});
  }

  Future<void> _confirmBooking() async {
    // Find nearest driver
    Driver? nearestDriver = _nearbyDrivers.isNotEmpty ? _nearbyDrivers[0] : null;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Booking'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Are you sure you want to book this ride?'),
              const SizedBox(height: 15),
              const Text('From:', style: TextStyle(fontSize: 12, color: Colors.grey)),
              Text(widget.currentAddress, 
                   style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 8),
              const Text('To:', style: TextStyle(fontSize: 12, color: Colors.grey)),
              Text(widget.destinationAddress, 
                   style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 10),
              Text('Distance: ${_totalDistance.toStringAsFixed(1)} km', 
                   style: const TextStyle(fontSize: 12)),
              Text('Estimated Time: $_estimatedTime minutes', 
                   style: const TextStyle(fontSize: 12)),
              Text('Driver: ${nearestDriver?.name ?? 'Not assigned'}', 
                   style: const TextStyle(fontSize: 12)),
              Text('Car: ${nearestDriver?.carModel ?? 'Not assigned'}', 
                   style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 10),
              Text('Total Price: \$${_estimatedPrice.toStringAsFixed(2)}', 
                   style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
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
              Navigator.pop(context);
              _processBooking();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text(
              'Confirm & Pay',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _processBooking() {
    // Simulate booking process
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
              ),
              const SizedBox(height: 20),
              const Text(
                'Processing your booking...',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close loading dialog
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Ride booked successfully! Driver is on the way.'),
          backgroundColor: Colors.green[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
      
      // Navigate back after delay
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context); // Go back to home screen
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Ride'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Map takes 70% of screen
          Expanded(
            flex: 7,
            child: Stack(
              children: [
                // Google Map
                if (_currentLocation != null)
                  GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: _currentLocation!,
                      zoom: 12,
                    ),
                    markers: _markers,
                    myLocationEnabled: false,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    compassEnabled: true,
                    onMapCreated: (controller) {
                      _mapController.complete(controller);
                    },
                  ),
                
                // Loading overlay
                if (_isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.7),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Loading ride details...',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Top info card
                Positioned(
                  top: 16,
                  left: 16,
                  right: 16,
                  child: _buildInfoCard(),
                ),
              ],
            ),
          ),
          
          // Booking panel takes 30% of screen
          Expanded(
            flex: 3,
            child: _buildBookingPanel(),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Route info
            Row(
              children: [
                Column(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 2,
                      height: 20,
                      color: Colors.grey[300],
                    ),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.currentAddress,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.destinationAddress,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const Divider(height: 20),
            
            // Distance and time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_totalDistance.toStringAsFixed(1)} km',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Distance',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_estimatedTime min',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Est. Time',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '\$${_estimatedPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const Text(
                      'Est. Fare',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingPanel() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          // Drag indicator
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ride type selection
                    const Text(
                      'Select Ride Type',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 80,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildRideTypeOption(
                            icon: Icons.directions_car,
                            title: 'Standard',
                            description: 'Car',
                            price: '\$${(_totalDistance * 1.2 + 2.5).toStringAsFixed(2)}',
                            selected: _selectedRideType == RideType.standard,
                            onTap: () {
                              setState(() {
                                _selectedRideType = RideType.standard;
                                _updateEstimatedPrice();
                              });
                            },
                          ),
                          _buildRideTypeOption(
                            icon: Icons.electric_rickshaw,
                            title: 'Economy',
                            description: 'Budget',
                            price: '\$${(_totalDistance * 0.9 + 2.5).toStringAsFixed(2)}',
                            selected: _selectedRideType == RideType.economy,
                            onTap: () {
                              setState(() {
                                _selectedRideType = RideType.economy;
                                _updateEstimatedPrice();
                              });
                            },
                          ),
                          _buildRideTypeOption(
                            icon: Icons.airport_shuttle,
                            title: 'Premium',
                            description: 'Luxury',
                            price: '\$${(_totalDistance * 2.0 + 2.5).toStringAsFixed(2)}',
                            selected: _selectedRideType == RideType.premium,
                            onTap: () {
                              setState(() {
                                _selectedRideType = RideType.premium;
                                _updateEstimatedPrice();
                              });
                            },
                          ),
                          _buildRideTypeOption(
                            icon: Icons.directions_bike,
                            title: 'Bike',
                            description: 'Fast',
                            price: '\$${(_totalDistance * 0.5 + 2.5).toStringAsFixed(2)}',
                            selected: _selectedRideType == RideType.bike,
                            onTap: () {
                              setState(() {
                                _selectedRideType = RideType.bike;
                                _updateEstimatedPrice();
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    
                 
                    
                    // Total and Book Button
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Amount:',
                                style: TextStyle(fontSize: 14),
                              ),
                              Text(
                                '\$${_estimatedPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    
                    // Book Now Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: _confirmBooking,
                        child: const Text(
                          'BOOK RIDE NOW',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRideTypeOption({
    required IconData icon,
    required String title,
    required String description,
    required String price,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.black : Colors.grey[200]!,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: selected ? Colors.white : Colors.black, size: 24),
            const SizedBox(height: 1),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : Colors.black,
              ),
            ),
            
            const SizedBox(height: 2),
            Text(
              price,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: selected ? Colors.white : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum RideType { standard, economy, premium, bike }

class Driver {
  final String id;
  final String name;
  final LatLng location;
  final double rating;
  final String carModel;
  final String licensePlate;
  final int eta;

  Driver({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.carModel,
    required this.licensePlate,
    required this.eta,
  });
}

// Random number generator helper
class RandomHelper {
  static final _random = math.Random();
  
  static double nextDouble() {
    return _random.nextDouble();
  }
  
  static int nextInt(int max) {
    return _random.nextInt(max);
  }
}