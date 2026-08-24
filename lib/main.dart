import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'models/plant.dart';
import 'screens/home_screen.dart';
import 'screens/plant_details_screen.dart';
import 'screens/plants_screen.dart';
import 'screens/profile_screen.dart';
import 'widgets/bloomly_bottom_nav.dart';

void main() {
  runApp(const BloomlyApp());
}

class BloomlyApp extends StatefulWidget {
  const BloomlyApp({super.key});

  @override
  State<BloomlyApp> createState() => _BloomlyAppState();
}

class _BloomlyAppState extends State<BloomlyApp> {
  int currentIndex = 0;

  void openPlant(Plant plant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return PlantDetailsScreen(
            plant: plant,
          );
        },
      ),
    );
  }

  Widget buildCurrentScreen() {
    if (currentIndex == 1) {
      return PlantsScreen(
        onPlantTap: openPlant,
      );
    }

    if (currentIndex == 3) {
      return const ProfileScreen();
    }

    return HomeScreen(
      onPlantTap: openPlant,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bloomly',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor:
        AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.sage,
        ),
      ),
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: buildCurrentScreen(),
        bottomNavigationBar:
        BloomlyBottomNav(
          currentIndex: currentIndex,
          onChanged: (int index) {
            if (index == 2) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Add plant feature coming soon 🌱',
                    ),
                  ),
                );
              return;
            }

            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}