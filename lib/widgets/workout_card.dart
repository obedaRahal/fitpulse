import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../theme/app_theme.dart';

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;

  const WorkoutCard({super.key, required this.workout, this.onTap});

  @override
  Widget build(BuildContext context) {
    final categoryColor = _getCategoryColor(workout.category);
    final categoryIcon = _getCategoryIcon(workout.category);

    final colorScheme = Theme.of(context).colorScheme;
    final onSurface = colorScheme.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: workout.isDone
                ? AppColors.success.withValues(alpha: 0.5)
                : colorScheme.outline.withValues(alpha: 0.12),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.dark.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [
            // Category Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    categoryColor,
                    categoryColor.withValues(alpha: 0.65),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(categoryIcon, color: Colors.white, size: 27),
            ),

            const SizedBox(width: 14),

            // Workout Information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: workout.isDone
                          ? onSurface.withValues(alpha: 0.60)
                          : onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      decoration: workout.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Row(
                    children: [
                      // Category Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: categoryColor.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          workout.category,
                          style: TextStyle(
                            color: categoryColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Icon(
                        Icons.access_time_rounded,
                        size: 13,
                        color: AppColors.muted,
                      ),

                      const SizedBox(width: 4),

                      Flexible(
                        child: Text(
                          '${workout.durationMinutes} min',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Completion Status
            Tooltip(
              message: workout.isDone
                  ? 'Workout completed'
                  : 'Workout not completed',
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: workout.isDone
                      ? AppColors.success.withValues(alpha: 0.12)
                      : AppColors.muted.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  workout.isDone ? Icons.check_rounded : Icons.schedule_rounded,
                  color: workout.isDone ? AppColors.success : AppColors.muted,
                  size: 19,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Cardio':
        return const Color(0xFFFF9B54);

      case 'Flexibility':
        return const Color(0xFF9B70D6);

      case 'Strength':
        return AppColors.primary;

      default:
        return AppColors.accent;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Cardio':
        return Icons.directions_run_rounded;

      case 'Flexibility':
        return Icons.self_improvement_rounded;

      case 'Strength':
        return Icons.fitness_center_rounded;

      default:
        return Icons.sports_gymnastics_rounded;
    }
  }
}
