class Workout {
  final String name;
  final String category;
  final int durationMinutes;
  final bool isDone;

  const Workout({
    required this.name,
    required this.category,
    required this.durationMinutes,
    required this.isDone,
  });

  Workout copyWith({
    String? name,
    String? category,
    int? durationMinutes,
    bool? isDone,
  }) {
    return Workout(
      name: name ?? this.name,
      category: category ?? this.category,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      isDone: isDone ?? this.isDone,
    );
  }
}
