import '../models/workout.dart';

const List<Workout> dummyWorkouts = [
  Workout(
    name: 'Push Ups',
    category: 'Strength',
    durationMinutes: 20,
    isDone: true,
  ),
  Workout(
    name: 'Running',
    category: 'Cardio',
    durationMinutes: 30,
    isDone: true,
  ),
  Workout(
    name: 'Squats',
    category: 'Strength',
    durationMinutes: 15,
    isDone: false,
  ),
  Workout(
    name: 'Cycling',
    category: 'Cardio',
    durationMinutes: 25,
    isDone: false,
  ),
  Workout(
    name: 'Yoga',
    category: 'Flexibility',
    durationMinutes: 40,
    isDone: true,
  ),
  Workout(
    name: 'Plank',
    category: 'Strength',
    durationMinutes: 10,
    isDone: false,
  ),
];
