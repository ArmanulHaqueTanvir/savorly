import 'package:flutter/material.dart';

import '../models/meal.dart';
import 'food_image.dart';

class MealCard extends StatelessWidget {
  const MealCard({
    required this.meal,
    required this.onTap,
    this.isFavorite = false,
    super.key,
  });

  final Meal meal;
  final VoidCallback onTap;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: const Color(0xFFF9FAF9),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            FoodImage(
              imageUrl: meal.imageUrl,
              width: 96,
              height: 96,
              borderRadius: 14,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      meal.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF252A27),
                      ),
                    ),
                    if (meal.category.isNotEmpty || meal.area.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        [
                          meal.category,
                          meal.area,
                        ].where((value) => value.isNotEmpty).join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF858A87),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (isFavorite)
              const Padding(
                padding: EdgeInsets.only(right: 14),
                child: Icon(Icons.bookmark, color: Color(0xFF109B70)),
              )
            else
              const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.chevron_right, color: Color(0xFF9A9D9B)),
              ),
          ],
        ),
      ),
    );
  }
}
