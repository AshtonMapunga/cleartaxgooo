import 'package:ehailing/features/book_ride/book_ride_screen.dart';
import 'package:ehailing/features/favourite/screens/favourite_places.dart';
import 'package:ehailing/features/notifications/notifications_screen.dart';
import 'package:ehailing/features/ride_history/ride_history_screen.dart';
import 'package:ehailing/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TaxHomeScreen extends StatefulWidget {
  const TaxHomeScreen({super.key});

  @override
  State<TaxHomeScreen> createState() => _TaxHomeScreenState();
}

class _TaxHomeScreenState extends State<TaxHomeScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _currentLocationController =
      TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Replace with your Google Maps API Key
  static const String _googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  LatLng? _currentLocation;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  bool _isLoading = true;
  bool _locationPermissionDenied = false;
  String _currentAddress = 'Fetching location...';

  // Places suggestions
  List<PlaceSuggestion> _placeSuggestions = [];
  Timer? _debounceTimer;

  // Default fallback location
  static const LatLng _defaultLocation = LatLng(37.7749, -122.4194);

  // Local state for ride type
  RideType _selectedRideType = RideType.car;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLocationPermission();
    });
  }

  @override
  void dispose() {
    _destinationController.dispose();
    _currentLocationController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkLocationPermission() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        setState(() {
          _locationPermissionDenied = true;
          _isLoading = false;
          _currentLocation = _defaultLocation;
          _currentAddress = 'Location service disabled';
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          setState(() {
            _locationPermissionDenied = true;
            _isLoading = false;
            _currentLocation = _defaultLocation;
            _currentAddress = 'Location permission denied';
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _locationPermissionDenied = true;
          _isLoading = false;
          _currentLocation = _defaultLocation;
          _currentAddress = 'Location permission permanently denied';
        });
        return;
      }

      await _getCurrentLocation();
    } catch (e) {
      print("Error checking permissions: $e");
      setState(() {
        _locationPermissionDenied = true;
        _isLoading = false;
        _currentLocation = _defaultLocation;
        _currentAddress = 'Error fetching location';
      });
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(const Duration(seconds: 10));

      await _updateCurrentAddress(position.latitude, position.longitude);

      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);

        // Add current location marker
        _markers.add(
          Marker(
            markerId: const MarkerId('current_location'),
            position: _currentLocation!,
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
            infoWindow: InfoWindow(title: _getShortAddress(_currentAddress)),
            zIndex: 2,
          ),
        );

        // Add some demo driver markers
        _addDemoDriverMarkers();

        _isLoading = false;
      });

      // Animate camera to current location
      if (_mapController.isCompleted) {
        final GoogleMapController controller = await _mapController.future;
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: _currentLocation!, zoom: 15),
          ),
        );
      }
    } catch (e) {
      print("Error getting location: $e");
      setState(() {
        _isLoading = false;
        _currentLocation = _defaultLocation;
        _currentAddress = 'Default Location - San Francisco';

        _markers.add(
          Marker(
            markerId: const MarkerId('default_location'),
            position: _defaultLocation,
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
            infoWindow: const InfoWindow(title: 'Default Location'),
          ),
        );
      });
    }
  }

  Future<void> _updateCurrentAddress(double lat, double lng) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$_googleMapsApiKey',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          setState(() {
            _currentAddress = data['results'][0]['formatted_address'];
            _currentLocationController.text = _currentAddress;
          });
        } else {
          setState(() {
            _currentAddress =
                'Lat: ${lat.toStringAsFixed(4)}, Lng: ${lng.toStringAsFixed(4)}';
            _currentLocationController.text = _currentAddress;
          });
        }
      }
    } catch (e) {
      print("Error getting address: $e");
      setState(() {
        _currentAddress =
            'Lat: ${lat.toStringAsFixed(4)}, Lng: ${lng.toStringAsFixed(4)}';
        _currentLocationController.text = _currentAddress;
      });
    }
  }

  String _getShortAddress(String fullAddress) {
    final parts = fullAddress.split(',');
    return parts.length > 1 ? '${parts[0]}, ${parts[1]}' : fullAddress;
  }

  Future<void> _searchPlaces(String query) async {
    if (query.isEmpty) {
      setState(() {
        _placeSuggestions.clear();
      });
      return;
    }

    try {
      final response = await http.get(
        Uri.parse(
          'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$query&key=$_googleMapsApiKey&components=country:us&language=en',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          setState(() {
            _placeSuggestions = (data['predictions'] as List)
                .map((prediction) => PlaceSuggestion.fromJson(prediction))
                .toList();
          });
        }
      }
    } catch (e) {
      print("Error searching places: $e");
    }
  }

  Future<void> _getPlaceDetails(String placeId) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://maps.googleapis.com/maps/api/place/details/json?placeid=$placeId&key=$_googleMapsApiKey',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          final result = data['result'];
          final geometry = result['geometry']['location'];
          final lat = geometry['lat'];
          final lng = geometry['lng'];
          final address = result['formatted_address'] ?? result['name'];

          // Update destination field
          _destinationController.text = address;

          // Clear existing destination marker
          _markers.removeWhere(
            (marker) => marker.markerId.value == 'destination',
          );

          // Add destination marker
          final destination = LatLng(lat, lng);
          _markers.add(
            Marker(
              markerId: const MarkerId('destination'),
              position: destination,
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueRed,
              ),
              infoWindow: InfoWindow(title: address),
            ),
          );

          // Clear existing polylines and add new route
          _polylines.clear();
          if (_currentLocation != null) {
            _addRoutePolyline(_currentLocation!, destination);
          }

          // Animate camera to show both locations
          if (_currentLocation != null && _mapController.isCompleted) {
            final GoogleMapController controller = await _mapController.future;
            final bounds = LatLngBounds(
              southwest: LatLng(
                _currentLocation!.latitude < lat
                    ? _currentLocation!.latitude
                    : lat,
                _currentLocation!.longitude < lng
                    ? _currentLocation!.longitude
                    : lng,
              ),
              northeast: LatLng(
                _currentLocation!.latitude > lat
                    ? _currentLocation!.latitude
                    : lat,
                _currentLocation!.longitude > lng
                    ? _currentLocation!.longitude
                    : lng,
              ),
            );

            controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
          }
        }
      }
    } catch (e) {
      print("Error getting place details: $e");
    }
  }

  void _addRoutePolyline(LatLng origin, LatLng destination) {
    // This is a simplified straight line for demo
    // In real app, you'd use Directions API to get actual route
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        color: Colors.blue,
        width: 4,
        points: [origin, destination],
      ),
    );
  }

  void _addDemoDriverMarkers() {
    if (_currentLocation == null) return;

    List<LatLng> driverLocations = [
      LatLng(
        _currentLocation!.latitude + 0.005,
        _currentLocation!.longitude + 0.005,
      ),
      LatLng(
        _currentLocation!.latitude - 0.003,
        _currentLocation!.longitude + 0.008,
      ),
      LatLng(
        _currentLocation!.latitude + 0.008,
        _currentLocation!.longitude - 0.002,
      ),
      LatLng(
        _currentLocation!.latitude - 0.006,
        _currentLocation!.longitude - 0.006,
      ),
    ];

    for (int i = 0; i < driverLocations.length; i++) {
      _markers.add(
        Marker(
          markerId: MarkerId('driver_$i'),
          position: driverLocations[i],
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: InfoWindow(title: 'Driver ${i + 1} Available'),
          rotation: 45,
        ),
      );
    }
  }

  Future<void> _goToMyLocation() async {
    try {
      if (_currentLocation != null) {
        final GoogleMapController controller = await _mapController.future;
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: _currentLocation!, zoom: 15),
          ),
        );
      } else {
        await _getCurrentLocation();
      }
    } catch (e) {
      print("Error going to location: $e");
    }
  }

  void _showDestinationSearch() {
    _destinationController.clear();
    _placeSuggestions.clear();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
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
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Search header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Search Destination',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Search field
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: TextField(
                      controller: _destinationController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        hintText: 'Type destination...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Colors.black,
                            width: 2,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        suffixIcon: _destinationController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 20),
                                onPressed: () {
                                  _destinationController.clear();
                                  setState(() {
                                    _placeSuggestions.clear();
                                  });
                                },
                              )
                            : null,
                      ),
                      autofocus: true,
                      onChanged: (value) {
                        // Debounce search
                        _debounceTimer?.cancel();
                        _debounceTimer = Timer(
                          const Duration(milliseconds: 500),
                          () {
                            _searchPlaces(value);
                          },
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Current location display
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue[50],
                            ),
                            child: Icon(
                              Icons.my_location,
                              color: Colors.blue[700],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Current Location',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _currentAddress,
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
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Suggestions list
                  Expanded(
                    child: _placeSuggestions.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 60,
                                  color: Colors.grey[300],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Search for destinations',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Type to find places',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 20),
                            itemCount: _placeSuggestions.length,
                            itemBuilder: (context, index) {
                              final suggestion = _placeSuggestions[index];
                              return Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () async {
                                    await _getPlaceDetails(suggestion.placeId);
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.grey[100],
                                          ),
                                          child: Icon(
                                            _getPlaceIcon(suggestion),
                                            color: Colors.red[600],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                suggestion.mainText,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              if (suggestion
                                                  .secondaryText
                                                  .isNotEmpty)
                                                Text(
                                                  suggestion.secondaryText,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  IconData _getPlaceIcon(PlaceSuggestion suggestion) {
    final description = suggestion.description.toLowerCase();
    if (description.contains('hotel') || description.contains('lodging')) {
      return Icons.hotel;
    } else if (description.contains('restaurant') ||
        description.contains('food')) {
      return Icons.restaurant;
    } else if (description.contains('mall') || description.contains('shop')) {
      return Icons.shopping_cart;
    } else if (description.contains('hospital') ||
        description.contains('clinic')) {
      return Icons.local_hospital;
    } else if (description.contains('airport')) {
      return Icons.flight;
    } else {
      return Icons.location_on;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          // Google Map
          if (_currentLocation != null)
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _currentLocation!,
                zoom: 14,
              ),
              markers: _markers,
              polylines: _polylines,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              compassEnabled: true,
              onMapCreated: (controller) {
                _mapController.complete(controller);
              },
            ),

          // Loading or placeholder
          if (_isLoading || _currentLocation == null)
            Container(
              color: Colors.grey[200],
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _isLoading ? 'Loading map...' : 'Map unavailable',
                      style: const TextStyle(fontSize: 16),
                    ),
                    if (_locationPermissionDenied)
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: ElevatedButton(
                          onPressed: _checkLocationPermission,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                          ),
                          child: const Text(
                            'Enable Location',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

          // Top App Bar
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: _buildAppBar(),
          ),

          // Search Bar
          Positioned(
            top: MediaQuery.of(context).padding.top + 80,
            left: 16,
            right: 16,
            child: _buildSearchBar(),
          ),

          // Location Button
          Positioned(
            bottom: 320,
            right: 16,
            child: FloatingActionButton(
              onPressed: _goToMyLocation,
              backgroundColor: Colors.white,
              mini: true,
              child: const Icon(
                Icons.my_location,
                color: Colors.black,
                size: 20,
              ),
              elevation: 3,
            ),
          ),

          // Bottom Ride Options Panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildRideOptionsPanel(),
          ),

          // Emergency Button
          Positioned(bottom: 300, right: 16, child: _buildEmergencyButton()),

          // Location Permission Warning
          if (_locationPermissionDenied && !_isLoading)
            Positioned(
              top: MediaQuery.of(context).padding.top + 180,
              left: 16,
              right: 16,
              child: _buildLocationWarning(),
            ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.black),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 40, color: Colors.black),
                ),
                SizedBox(height: 10),
                Text(
                  'John Doe',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'john.doe@example.com',
                  style: TextStyle(color: Colors.grey[300], fontSize: 14),
                ),
              ],
            ),
          ),

          // Drawer Items
          _buildDrawerItem(
            icon: Icons.home,
            title: 'Home',
            onTap: () {
              Navigator.pop(context);
            },
          ),

          _buildDrawerItem(
            icon: Icons.history,
            title: 'Ride History',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RideHistoryScreen(),
                ),
              );
            },
          ),

          _buildDrawerItem(
            icon: Icons.payment,
            title: 'Payment Methods',
            onTap: () {
              Navigator.pop(context);
              // Navigate to payment methods screen
            },
          ),
          _buildDrawerItem(
            icon: Icons.favorite,
            title: 'Favorite Places',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritePlacesScreen(),
                ),
              );
            },
          ),

          _buildDrawerItem(
            icon: Icons.help,
            title: 'Help & Support',
            onTap: () {
              Navigator.pop(context);
            },
          ),

          _buildDrawerItem(
            icon: Icons.settings,
            title: 'Settings',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),

          Divider(),

          _buildDrawerItem(
            icon: Icons.logout,
            title: 'Logout',
            onTap: () {
              Navigator.pop(context);
              // Handle logout
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Logout'),
                  content: Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Perform logout
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: Text('Logout'),
                    ),
                  ],
                ),
              );
            },
            color: Colors.red,
          ),

          SizedBox(height: 20),

          // App Info
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ehailing App',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  'Version 1.0.0',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 10),
                Text(
                  '© 2024 Ehailing. All rights reserved.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildLocationWarning() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange),
      ),
      child: Row(
        children: [
          Icon(Icons.warning, color: Colors.orange[800]),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location Access Needed',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange[900],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Enable location to see nearby drivers',
                  style: TextStyle(fontSize: 12, color: Colors.orange[800]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[100],
              ),
              child: const Icon(Icons.menu, color: Colors.black, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Current Location',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  _currentAddress,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ),
              );
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[100],
              ),
              child: const Icon(
                Icons.notifications_none,
                color: Colors.black,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: _showDestinationSearch,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _destinationController.text.isEmpty
                        ? 'Where to?'
                        : _destinationController.text,
                    style: TextStyle(
                      fontSize: _destinationController.text.isEmpty ? 16 : 14,
                      color: _destinationController.text.isEmpty
                          ? Colors.grey[600]
                          : Colors.black,
                      fontWeight: _destinationController.text.isEmpty
                          ? FontWeight.normal
                          : FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (_destinationController.text.isNotEmpty)
                    const Text(
                      'Destination',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
          ),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[100],
            ),
            child: Icon(
              Icons.favorite_border,
              color: Colors.grey[600],
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRideOptionsPanel() {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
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
          // Drag Indicator
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Ride Options
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildRideOption(
                  icon: Icons.directions_car,
                  title: 'Standard',
                  description: '4 seats • AC',
                  selected: _selectedRideType == RideType.car,
                  onTap: () => setState(() => _selectedRideType = RideType.car),
                  color: Colors.black,
                ),
                _buildRideOption(
                  icon: Icons.electric_rickshaw,
                  title: 'Economy',
                  description: 'Budget friendly',
                  selected: _selectedRideType == RideType.bike,
                  onTap: () =>
                      setState(() => _selectedRideType = RideType.bike),
                  color: Colors.green,
                ),
                _buildRideOption(
                  icon: Icons.airport_shuttle,
                  title: 'Premium',
                  description: 'Luxury ride',
                  selected: _selectedRideType == RideType.taxi,
                  onTap: () =>
                      setState(() => _selectedRideType = RideType.taxi),
                  color: Colors.blue,
                ),
                _buildRideOption(
                  icon: Icons.directions_bike,
                  title: 'Bike',
                  description: '1 seat • Fast',
                  selected: _selectedRideType == RideType.van,
                  onTap: () => setState(() => _selectedRideType = RideType.van),
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Book Now Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 0,
                ),
                onPressed: _confirmRide,
                child: const Text(
                  'CONTINUE EHAILING RIDE',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildRideOption({
    required IconData icon,
    required String title,
    required String description,
    required bool selected,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? color : Colors.grey[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? color : Colors.grey[200]!,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: selected ? Colors.white : color, size: 28),
            const SizedBox(height: 3),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: selected
                    ? Colors.white.withOpacity(0.8)
                    : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyButton() {
    return FloatingActionButton(
      onPressed: _showEmergencyOptions,
      backgroundColor: Colors.red,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emergency, color: Colors.white, size: 24),
          SizedBox(height: 2),
          Text(
            'SOS',
            style: TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmRide() {
    if (_destinationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select a destination first'),
          backgroundColor: Colors.orange[700],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookRideScreen(
          destinationAddress: _destinationController.text,
          destinationLatLng: LatLng(
            -18.0122,
            31.0756,
          ), // Store this when getting place details
          currentAddress: _currentAddress,
        ),
      ),
    );
  }

  void _showEmergencyOptions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Emergency Assistance'),
        content: const Text('Choose an emergency option:'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                  content: Text('Emergency services notified'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Call Emergency'),
          ),
        ],
      ),
    );
  }
}

enum RideType { car, bike, taxi, van }

// Place Suggestion model
class PlaceSuggestion {
  final String description;
  final String placeId;
  final String mainText;
  final String secondaryText;

  PlaceSuggestion({
    required this.description,
    required this.placeId,
    required this.mainText,
    required this.secondaryText,
  });

  factory PlaceSuggestion.fromJson(Map<String, dynamic> json) {
    final structuredFormatting = json['structured_formatting'] ?? {};
    return PlaceSuggestion(
      description: json['description'] ?? '',
      placeId: json['place_id'] ?? '',
      mainText: structuredFormatting['main_text'] ?? '',
      secondaryText: structuredFormatting['secondary_text'] ?? '',
    );
  }
}
