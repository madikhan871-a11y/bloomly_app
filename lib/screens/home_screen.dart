import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/care_task.dart';
import '../models/plant.dart';
import '../widgets/care_progress.dart';
import '../widgets/care_task_card.dart';
import '../widgets/plant_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<Plant>? onPlantTap;

  const HomeScreen({
    super.key,
    this.onPlantTap,
  });

  static const List<Plant> plants = [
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
  ];

  static const List<CareTask> tasks = [
    CareTask(
      plantName: 'Monstera',
      action: 'Give it a good drink',
      time: 'Today • 9:00 AM',
      emoji: '💧',
      completed: true,
    ),
    CareTask(
      plantName: 'Peace Lily',
      action: 'Check soil moisture',
      time: 'Today • 5:00 PM',
      emoji: '🌱',
      completed: false,
    ),
    CareTask(
      plantName: 'Snake Plant',
      action: 'Rotate towards sunlight',
      time: 'Today • 6:30 PM',
      emoji: '☀️',
      completed: false,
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
            28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'GOOD MORNING 🌿',
                          style: TextStyle(
                            color: AppColors.sage,
                            fontSize: 8,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Let\'s care for your plants.',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 43,
                    width: 43,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                      BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.border,
                      ),
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.darkGreen,
                      size: 20,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              const CareProgress(
                completed: 1,
                total: 3,
              ),

              const SizedBox(height: 25),

              const SectionTitle(
                title: 'My plants',
                action: 'See all',
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 235,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: plants.map((plant) {
                    return PlantCard(
                      plant: plant,
                      onTap: onPlantTap == null
                          ? null
                          : () => onPlantTap!(plant),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 25),

              const SectionTitle(
                title: 'Today\'s care',
                action: 'View schedule',
              ),

              const SizedBox(height: 12),

              ...tasks.map(
                    (task) => CareTaskCard(
                  task: task,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius:
                  BorderRadius.circular(23),
                ),
                child: const Row(
                  children: [
                    Text(
                      '🌤️',
                      style: TextStyle(fontSize: 27),
                    ),
                    SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Perfect plant weather',
                            style: TextStyle(
                              color: AppColors.darkGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Bright day ahead. Your plants will love the natural light.',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 8,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}