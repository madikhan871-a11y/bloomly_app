import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/care_task.dart';

class CareTaskCard extends StatelessWidget {
  final CareTask task;

  const CareTaskCard({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 47,
            width: 47,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              borderRadius:
              BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              task.emoji,
              style: const TextStyle(fontSize: 23),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  task.plantName,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  task.action,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 9,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  task.time,
                  style: const TextStyle(
                    color: AppColors.sage,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 28,
            width: 28,
            decoration: BoxDecoration(
              color: task.completed
                  ? AppColors.sage
                  : AppColors.cream,
              shape: BoxShape.circle,
            ),
            child: Icon(
              task.completed
                  ? Icons.check_rounded
                  : Icons.arrow_forward_rounded,
              color: task.completed
                  ? Colors.white
                  : AppColors.darkGreen,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}