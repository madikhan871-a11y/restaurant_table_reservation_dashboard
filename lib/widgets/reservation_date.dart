import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ReservationDate extends StatelessWidget {
  const ReservationDate({super.key});

  @override
  Widget build(BuildContext context) {
    final dates = [
      ('18', 'MON'),
      ('19', 'TUE'),
      ('20', 'WED'),
      ('21', 'THU'),
      ('22', 'FRI'),
    ];

    return Row(
      children: List.generate(
        dates.length,
            (index) {
          final selected = index == 3;

          return Expanded(
            child: Container(
              margin: EdgeInsets.only(
                right: index == dates.length - 1
                    ? 0
                    : 7,
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.orange
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: selected
                      ? AppColors.orange
                      : AppColors.border,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    dates[index].$2,
                    style: TextStyle(
                      color: selected
                          ? Colors.white70
                          : AppColors.muted,
                      fontSize: 7,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    dates[index].$1,
                    style: TextStyle(
                      color: selected
                          ? AppColors.white
                          : AppColors.brown,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}