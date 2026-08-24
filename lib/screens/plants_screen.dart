import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/plant.dart';
import '../widgets/plant_card.dart';
import '../widgets/section_title.dart';

class PlantsScreen extends StatelessWidget {
  final ValueChanged<Plant> onPlantTap;

  const PlantsScreen({
    super.key,
    required this.onPlantTap,
  });

  static const plants = [
    Plant(
      name: 'Monstera',
      type: 'Tropical plant',
      emoji: '🌿',
      water: 'Every 7 days',
      sunlight: 'Bright indirect',
      humidity: '60–70%',
      health: 94,
      nextCare: 'Today',
    ),
    Plant(
      name: 'Peace Lily',
      type: 'Flowering plant',
      emoji: '🪴',
      water: 'Every 5 days',
      sunlight: 'Medium',
      humidity: '55–65%',
      health: 88,
      nextCare: 'Tomorrow',
    ),
    Plant(
      name: 'Snake Plant',
      type: 'Low maintenance',
      emoji: '🌱',
      water: 'Every 14 days',
      sunlight: 'Low to bright',
      humidity: '40–50%',
      health: 97,
      nextCare: 'Fri',
    ),
    Plant(
      name: 'Fiddle Leaf',
      type: 'Indoor tree',
      emoji: '🍃',
      water: 'Every 8 days',
      sunlight: 'Bright',
      humidity: '50–60%',
      health: 91,
      nextCare: 'Sat',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            18,
            18,
            18,
            30,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              const Text(
                'My garden',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                '4 happy plants in your collection',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 9,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    icon: Icon(
                      Icons.search_rounded,
                      color: AppColors.muted,
                    ),
                    hintText: 'Search your plants...',
                    hintStyle: TextStyle(
                      color: AppColors.muted,
                      fontSize: 9,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const SectionTitle(
                title: 'Collections',
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _Category(
                      title: 'All plants',
                      selected: true,
                    ),
                    _Category(
                      title: 'Tropical',
                    ),
                    _Category(
                      title: 'Flowering',
                    ),
                    _Category(
                      title: 'Low care',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              GridView.builder(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                itemCount: plants.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 11,
                  mainAxisSpacing: 11,
                  childAspectRatio: 0.73,
                ),
                itemBuilder: (context, index) {
                  return PlantCard(
                    plant: plants[index],
                    onTap: () =>
                        onPlantTap(plants[index]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Category extends StatelessWidget {
  final String title;
  final bool selected;

  const _Category({
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
      ),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.darkGreen
            : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected
              ? AppColors.darkGreen
              : AppColors.border,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: TextStyle(
          color: selected
              ? Colors.white
              : AppColors.muted,
          fontSize: 8,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}