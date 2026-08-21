import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/restaurant_table.dart';
import 'table_item.dart';

class TableMap extends StatefulWidget {
  const TableMap({super.key});

  @override
  State<TableMap> createState() =>
      _TableMapState();
}

class _TableMapState extends State<TableMap> {
  int? selectedTable;

  static const tables = [
    RestaurantTable(
      number: 1,
      seats: 2,
      status: 'available',
    ),
    RestaurantTable(
      number: 2,
      seats: 4,
      status: 'reserved',
    ),
    RestaurantTable(
      number: 3,
      seats: 4,
      status: 'available',
    ),
    RestaurantTable(
      number: 4,
      seats: 6,
      status: 'available',
    ),
    RestaurantTable(
      number: 5,
      seats: 2,
      status: 'reserved',
    ),
    RestaurantTable(
      number: 6,
      seats: 4,
      status: 'available',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _legend(
                AppColors.green,
                'Available',
              ),
              const SizedBox(width: 12),
              _legend(
                AppColors.yellow,
                'Selected',
              ),
              const SizedBox(width: 12),
              _legend(
                AppColors.red,
                'Reserved',
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: tables.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              final table = tables[index];

              return TableItem(
                table: table,
                selected:
                selectedTable == table.number,
                onTap: () {
                  setState(() {
                    selectedTable = table.number;
                  });
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _legend(
      Color color,
      String text,
      ) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 7,
          ),
        ),
      ],
    );
  }
}