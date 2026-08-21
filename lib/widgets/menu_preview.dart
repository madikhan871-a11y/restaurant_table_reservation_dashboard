import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/menu_item.dart';

class MenuPreview extends StatelessWidget {
  const MenuPreview({super.key});

  static const items = [
    MenuItem(
      name: 'Truffle Pasta',
      description: 'Creamy parmesan & herbs',
      price: 'Rs. 1,850',
      emoji: '🍝',
    ),
    MenuItem(
      name: 'Grilled Salmon',
      description: 'Herbs, lemon & vegetables',
      price: 'Rs. 2,450',
      emoji: '🐟',
    ),
    MenuItem(
      name: 'Chocolate Tart',
      description: 'Dark chocolate & vanilla',
      price: 'Rs. 950',
      emoji: '🍰',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) =>
        const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final item = items[index];

          return Container(
            width: 180,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 55,
                  height: 68,
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      item.emoji,
                      style:
                      const TextStyle(fontSize: 27),
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.brown,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        maxLines: 2,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.price,
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}