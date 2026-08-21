import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class GuestSelector extends StatefulWidget {
  const GuestSelector({super.key});

  @override
  State<GuestSelector> createState() =>
      _GuestSelectorState();
}

class _GuestSelectorState
    extends State<GuestSelector> {
  int guests = 2;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.people_outline_rounded,
            color: AppColors.orange,
            size: 20,
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Text(
              'Guests',
              style: TextStyle(
                color: AppColors.brownSoft,
                fontSize: 9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          _button(
            Icons.remove_rounded,
                () {
              if (guests > 1) {
                setState(() => guests--);
              }
            },
          ),
          SizedBox(
            width: 30,
            child: Text(
              '$guests',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.brown,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          _button(
            Icons.add_rounded,
                () {
              if (guests < 12) {
                setState(() => guests++);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _button(
      IconData icon,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 14,
          color: AppColors.brown,
        ),
      ),
    );
  }
}