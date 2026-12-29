import 'package:fitpulse/data/dummy_workouts.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/theme/app_theme.dart';
import 'package:fitpulse/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/workout_list_screen.dart';

void main() {
  runApp(const FitPulseApp());
}

class FitPulseApp extends StatelessWidget {
  const FitPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitPulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late List<Workout> workouts;

  @override
  void initState() {
    super.initState();

    // إنشاء نسخة قابلة للتعديل من بيانات التمارين الأصلية
    workouts = List<Workout>.of(dummyWorkouts);
  }

  // تغيير حالة التمرين
  void toggleWorkout(Workout workout) {
    final index = workouts.indexOf(workout);

    if (index == -1) return;

    setState(() {
      workouts[index] = workout.copyWith(isDone: !workout.isDone);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(workouts: workouts),
      WorkoutListScreen(workouts: workouts, onWorkoutToggle: toggleWorkout),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),
      bottomNavigationBar: CustomBottomNavBar(
        style: NavBarStyle.floatingMinimal,
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
