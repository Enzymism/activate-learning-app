class CourseProgress {
  final String id;
  final String title;
  final int completedLessons;
  final int totalLessons;
  final double progressPercent;

  const CourseProgress({
    required this.id,
    required this.title,
    required this.completedLessons,
    required this.totalLessons,
    this.progressPercent = 0,
  });

  double get progress => totalLessons > 0 ? completedLessons / totalLessons : 0;
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final bool isEarned;
  final String icon;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.isEarned,
    required this.icon,
  });
}
