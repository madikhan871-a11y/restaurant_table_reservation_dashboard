import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/guest_selector.dart';
import '../widgets/menu_preview.dart';
import '../widgets/reservation_date.dart';
import '../widgets/restaurant_header.dart';
import '../widgets/table_map.dart';
import '../widgets/time_slot.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            18,
            18,
            18,
            30,
          ),
          children: [
            const RestaurantHeader(),
            const SizedBox(height: 22),
            _sectionTitle(
              'Choose a date',
              'August 2026',
            ),
            const SizedBox(height: 10),
            const ReservationDate(),
            const SizedBox(height: 17),
            const GuestSelector(),
            const SizedBox(height: 22),
            _sectionTitle(
              'Select your table',
              'Floor plan',
            ),
            const SizedBox(height: 10),
            const TableMap(),
            const SizedBox(height: 21),
            _sectionTitle(
              'Available time',
              'Today',
            ),
            const SizedBox(height: 10),
            const TimeSlot(),
            const SizedBox(height: 22),
            _sectionTitle(
              'Chef\'s favorites',
              'View menu',
            ),
            const SizedBox(height: 10),
            const MenuPreview(),
            const SizedBox(height: 22),
            _reserveButton(context),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(
      String title,
      String action,
      ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.brown,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: AppColors.orange,
            fontSize: 8,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _reserveButton(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Your table reservation has been selected.',
              ),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        icon: const Icon(
          Icons.event_available_rounded,
          size: 18,
        ),
        label: const Text(
          'Reserve Table',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}