import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class TimeSlot extends StatefulWidget {
  const TimeSlot({super.key});

  @override
  State<TimeSlot> createState() =>
      _TimeSlotState();
}

class _TimeSlotState extends State<TimeSlot> {
  int selected = 1;

  final times = [
    '06:00 PM',
    '07:00 PM',
    '08:00 PM',
    '09:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: times.length,
        separatorBuilder: (_, __) =>
        const SizedBox(width: 7),
        itemBuilder: (context, index) {
          final isSelected = selected == index;

          return InkWell(
            onTap: () {
              setState(() => selected = index);
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 14,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.brown
                    : AppColors.surface,
                borderRadius:
                BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? AppColors.brown
                      : AppColors.border,
                ),
              ),
              child: Text(
                times[index],
                style: TextStyle(
                  color: isSelected
                      ? AppColors.white
                      : AppColors.brownSoft,
                  fontSize: 8,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}