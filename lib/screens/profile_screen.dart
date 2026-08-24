import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            18,
            20,
            18,
            30,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              const Text(
                'My profile',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius:
                  BorderRadius.circular(27),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: const Column(
                  children: [
                    CircleAvatar(
                      radius: 38,
                      backgroundColor:
                      AppColors.lightGreen,
                      child: Text(
                        'MN',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    SizedBox(height: 11),
                    Text(
                      'Madiha Naz',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Plant lover • Since 2026',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: const [
                  StatCard(
                    value: '4',
                    label: 'Plants',
                    icon: Icons.local_florist_outlined,
                  ),
                  SizedBox(width: 9),
                  StatCard(
                    value: '12',
                    label: 'Day streak',
                    icon: Icons.local_fire_department_outlined,
                  ),
                  SizedBox(width: 9),
                  StatCard(
                    value: '94%',
                    label: 'Avg health',
                    icon: Icons.favorite_outline_rounded,
                  ),
                ],
              ),

              const SizedBox(height: 26),

              const SectionTitle(
                title: 'Preferences',
              ),

              const SizedBox(height: 12),

              const _ProfileOption(
                icon: Icons.notifications_none_rounded,
                title: 'Care reminders',
                subtitle: 'Get notified when plants need care',
              ),
              const _ProfileOption(
                icon: Icons.calendar_month_outlined,
                title: 'Care schedule',
                subtitle: 'Manage your watering routine',
              ),
              const _ProfileOption(
                icon: Icons.cloud_outlined,
                title: 'Weather updates',
                subtitle: 'Use local weather for care tips',
              ),
              const _ProfileOption(
                icon: Icons.settings_outlined,
                title: 'Settings',
                subtitle: 'App preferences and account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: AppColors.darkGreen,
              size: 19,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 7,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 19,
          ),
        ],
      ),
    );
  }
}