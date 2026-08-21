import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class RestaurantHeader extends StatelessWidget {
  const RestaurantHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.brown,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Center(
            child: Text(
              '🍽️',
              style: TextStyle(fontSize: 23),
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                'WELCOME TO',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 8,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'The Olive Table',
                style: TextStyle(
                  color: AppColors.brown,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 9,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: AppColors.green.withValues(
              alpha: 0.11,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 4,
                backgroundColor: AppColors.green,
              ),
              SizedBox(width: 5),
              Text(
                'Open',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 8,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}