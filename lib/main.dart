import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const RestaurantReservationApp());
}

class RestaurantReservationApp extends StatelessWidget {
  const RestaurantReservationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The Olive Table',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor:
        AppColors.background,
      ),
      home: const HomeScreen(),
    );
  }
}