
import 'package:flutter/material.dart';

import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/widgets/fitpulse_app_bar.dart';

import '../theme/app_theme.dart';
import '../widgets/workout_card.dart';

class WorkoutListScreen extends StatelessWidget {
  final List<Workout> workouts;
  final ValueChanged<Workout> onWorkoutToggle;

  const WorkoutListScreen({
    super.key,
    required this.workouts,
    required this.onWorkoutToggle,
  });

  @override
  Widget build(BuildContext context) {
    final completedWorkouts =
        workouts.where((workout) => workout.isDone).length;

    final totalWorkouts = workouts.length;

    final progress = totalWorkouts == 0
        ? 0.0
        : completedWorkouts / totalWorkouts;

    return Scaffold(
      appBar: const FitPulseAppBar(),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        itemCount: workouts.isEmpty ? 4 : totalWorkouts + 3,
        itemBuilder: (context, index) {

          // 1. Greeting Header
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Stay Consistent! 💪',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Every workout brings you closer to your goals.',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
          }

          // 2. Workout Progress Card
          if (index == 1) {
            return _buildProgressCard(
              completedWorkouts: completedWorkouts,
              totalWorkouts: totalWorkouts,
              progress: progress,
            );
          }

          // 3. Workout List Header
          if (index == 2) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Workouts',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '$totalWorkouts ${totalWorkouts == 1 ? 'Exercise' : 'Exercises'}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          }

          // 4. Empty State
          if (workouts.isEmpty) {
            return _buildEmptyState();
          }

          // 5. Workout Cards
          final workout = workouts[index - 3];

          return WorkoutCard(
            workout: workout,
            onTap: () => onWorkoutToggle(workout),
          );
        },
      ),
    );
  }

  // Workout Progress Card
  Widget _buildProgressCard({
    required int completedWorkouts,
    required int totalWorkouts,
    required double progress,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.secondary,
              AppColors.accent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.2),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WORKOUT PROGRESS',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$completedWorkouts of $totalWorkouts completed',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white24,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(progress * 100).round()}% completed',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(
              Icons.emoji_events_rounded,
              color: Colors.white,
              size: 42,
            ),
          ],
        ),
      ),
    );
  }

  // Empty State
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 35,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.fitness_center_rounded,
            size: 45,
            color: AppColors.muted,
          ),
          SizedBox(height: 12),
          Text(
            'No workouts available',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Your workouts will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
