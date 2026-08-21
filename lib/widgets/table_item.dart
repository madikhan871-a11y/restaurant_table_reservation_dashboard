import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/restaurant_table.dart';

class TableItem extends StatelessWidget {
  final RestaurantTable table;
  final bool selected;
  final VoidCallback onTap;

  const TableItem({
    super.key,
    required this.table,
    required this.selected,
    required this.onTap,
  });

  Color get color {
    if (selected) return AppColors.yellow;

    switch (table.status) {
      case 'available':
        return AppColors.green;
      case 'reserved':
        return AppColors.red;
      default:
        return AppColors.muted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final available =
        table.status == 'available';

    return InkWell(
      onTap: available ? onTap : null,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.45),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              Icons.table_restaurant_rounded,
              color: color,
              size: 23,
            ),
            const SizedBox(height: 4),
            Text(
              'Table ${table.number}',
              style: TextStyle(
                color: AppColors.brown,
                fontSize: 8,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${table.seats} seats',
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}