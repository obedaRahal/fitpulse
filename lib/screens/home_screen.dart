
import 'package:flutter/material.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/widgets/fitpulse_app_bar.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  final List<Workout> workouts;

  const HomeScreen({
    super.key,
    required this.workouts,
  });

  @override
  Widget build(BuildContext context) {
    final completedWorkouts =
        workouts.where((workout) => workout.isDone).length;

    final totalWorkouts = workouts.length;

    final remainingWorkouts = totalWorkouts - completedWorkouts;

    final completedMinutes = workouts
        .where((workout) => workout.isDone)
        .fold<int>(
          0,
          (total, workout) => total + workout.durationMinutes,
        );

    final progress = totalWorkouts == 0
        ? 0.0
        : completedWorkouts / totalWorkouts;

    final focusWorkout = workouts.cast<Workout?>().firstWhere(
          (workout) => !workout!.isDone,
          orElse: () => null,
        );

    return Scaffold(
      appBar: const FitPulseAppBar(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text(
              'Hello, Athlete! 👋',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 6),

            Text(
              'Ready to become stronger today?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 28),

            // Workout Progress
            _buildProgressCard(
              completedWorkouts: completedWorkouts,
              totalWorkouts: totalWorkouts,
              progress: progress,
            ),

            const SizedBox(height: 28),

            // Statistics Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Activity',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Text(
                  'Overall',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Statistics Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Workouts',
                    value: completedWorkouts.toString(),
                    icon: Icons.fitness_center_rounded,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Minutes',
                    value: completedMinutes.toString(),
                    icon: Icons.timer_rounded,
                    color: AppColors.accent,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Remaining',
                    value: remainingWorkouts.toString(),
                    icon: Icons.pending_actions_rounded,
                    color: const Color(0xFFFF9B54),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Today's Focus Header
            Text(
              "Today's Focus",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 14),

            // Today's Focus Card
            _buildFocusCard(
              focusWorkout: focusWorkout,
              hasWorkouts: workouts.isNotEmpty,
            ),
          ],
        ),
      ),
    );
  }

  // Workout Progress Card
  Widget _buildProgressCard({
    required int completedWorkouts,
    required int totalWorkouts,
    required double progress,
  }) {
    final String message;
    final String status;

    if (totalWorkouts == 0) {
      message = 'Add workouts to get started.';
      status = 'Ready to start';
    } else if (progress == 1.0) {
      message = 'You completed all your workouts!';
      status = 'Goal completed! 🎉';
    } else if (progress >= 0.5) {
      message = 'You are making great progress!';
      status = 'Keep it up! 🔥';
    } else {
      message = 'Every workout counts. Keep going!';
      status = 'Stay motivated! 💪';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.secondary,
            AppColors.accent,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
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
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '$completedWorkouts of $totalWorkouts workouts completed',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Circular Progress
          SizedBox(
            width: 82,
            height: 82,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(
                  width: 82,
                  height: 82,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 7,
                    backgroundColor: Colors.white24,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                  ),
                ),

                Text(
                  '${(progress * 100).round()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Activity Statistics Card
  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 8,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.dark.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: color,
              size: 19,
            ),
          ),

          const SizedBox(height: 5),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                color: colorScheme.onSurface,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(height: 2),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Today's Focus Card
  Widget _buildFocusCard({
    required Workout? focusWorkout,
    required bool hasWorkouts,
  }) {
    final String title;
    final String subtitle;
    final IconData icon;

    if (!hasWorkouts) {
      title = 'No workouts yet';
      subtitle = 'Your workouts will appear here.';
      icon = Icons.add_rounded;
    } else if (focusWorkout == null) {
      title = 'All workouts completed!';
      subtitle = 'Great work! You finished everything.';
      icon = Icons.emoji_events_rounded;
    } else {
      title = focusWorkout.name;
      subtitle =
          '${focusWorkout.category} • ${focusWorkout.durationMinutes} min';
      icon = Icons.bolt_rounded;
    }

    return Builder(
      builder: (context) {
        final colorScheme = Theme.of(context).colorScheme;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorScheme.outline.withValues(alpha: 0.12),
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
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.secondary,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Icon(
                focusWorkout == null
                    ? Icons.check_circle_rounded
                    : Icons.arrow_forward_ios_rounded,
                color: focusWorkout == null
                    ? AppColors.success
                    : AppColors.muted,
                size: 16,
              ),
            ],
          ),
        );
      },
    );
  }
}
