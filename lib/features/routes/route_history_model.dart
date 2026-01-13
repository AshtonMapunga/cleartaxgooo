// lib/features/routes/models/route_history.dart
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RouteHistory {
  final String id;
  final String pickupAddress;
  final String destinationAddress;
  final LatLng pickupLatLng;
  final LatLng destinationLatLng;
  final DateTime dateTime;
  final Duration duration;
  final double distance; // in kilometers
  final double fare;
  final String driverName;
  final double driverRating;
  final String vehicleType;
  final String vehicleNumber;
  final String paymentMethod;
  final int rating; // user's rating (1-5)
  final List<LatLng> routePolyline;

  RouteHistory({
    required this.id,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.pickupLatLng,
    required this.destinationLatLng,
    required this.dateTime,
    required this.duration,
    required this.distance,
    required this.fare,
    required this.driverName,
    required this.driverRating,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.paymentMethod,
    required this.rating,
    required this.routePolyline,
  });
}