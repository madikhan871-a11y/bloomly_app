import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/plant.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback? onTap;

  const PlantCard({
    super.key,
    required this.plant,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 165,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius:
                  BorderRadius.circular(19),
                ),
                alignment: Alignment.center,
                child: Text(
                  plant.emoji,
                  style: const TextStyle(
                    fontSize: 55,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              plant.name,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              plant.type,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 8,
              ),
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                const Icon(
                  Icons.water_drop_outlined,
                  color: AppColors.sage,
                  size: 13,
                ),
                const SizedBox(width: 4),
                Text(
                  plant.nextCare,
                  style: const TextStyle(
                    color: AppColors.sage,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}