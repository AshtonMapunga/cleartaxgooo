import 'package:ehailing/features/home/screens/tax_booking_homescreen.dart';
import 'package:ehailing/onboarding/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RideProvider()),
      ],
      child: const DeliveryApp(),
    ),
  );}

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ehailing',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}
enum RideType { car, bike, taxi, van }

class RideProvider with ChangeNotifier {
  RideType _selectedRideType = RideType.car;

  RideType get selectedRideType => _selectedRideType;

  void selectRideType(RideType type) {
    _selectedRideType = type;
    notifyListeners();
  }
}
